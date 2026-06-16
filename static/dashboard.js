const currency = new Intl.NumberFormat("en-SA", {
    style: "currency",
    currency: "SAR",
    maximumFractionDigits: 0,
});

const charts = {};
const colors = {
    blue: "#2563eb",
    teal: "#0f766e",
    tealLight: "#14b8a6",
    orange: "#f59e0b",
    red: "#ef4444",
    text: "#172033",
    muted: "#667085",
    grid: "#eef2f7",
};
const palette = [colors.blue, colors.tealLight, colors.orange, colors.red, colors.teal];

function queryString() {
    return window.location.search || "";
}

async function getJson(path) {
    const response = await fetch(`${path}${queryString()}`);
    if (!response.ok) throw new Error(`Request failed: ${path}`);
    return response.json();
}

function setText(id, value) {
    document.getElementById(id).textContent = value;
}

function chartData(rows) {
    return {
        labels: rows.map((row) => row.label),
        values: rows.map((row) => row.value),
    };
}

function renderChart(id, type, labels, datasets, options = {}) {
    if (charts[id]) charts[id].destroy();
    charts[id] = new Chart(document.getElementById(id), {
        type,
        data: { labels, datasets },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            layout: { padding: { top: 4, right: 4, bottom: 0, left: 0 } },
            plugins: {
                legend: {
                    display: type !== "bar" || datasets.length > 1,
                    position: "bottom",
                    labels: {
                        boxWidth: 10,
                        boxHeight: 10,
                        color: colors.muted,
                        font: { size: 12, weight: "700" },
                        usePointStyle: true,
                    },
                },
                tooltip: {
                    backgroundColor: "#172033",
                    padding: 12,
                    cornerRadius: 8,
                    titleFont: { size: 12, weight: "700" },
                    bodyFont: { size: 12 },
                },
            },
            scales: type === "doughnut" ? {} : {
                y: {
                    beginAtZero: true,
                    border: { display: false },
                    grid: { color: colors.grid },
                    ticks: { color: colors.muted, font: { size: 11, weight: "600" } },
                },
                x: {
                    border: { display: false },
                    grid: { display: false },
                    ticks: { color: colors.muted, font: { size: 11, weight: "600" } },
                },
            },
            ...options,
        },
    });
}

async function loadKpis() {
    const data = await getJson("/api/kpis");
    setText("kpiProducts", data.total_products || 0);
    setText("kpiSuppliers", data.total_suppliers || 0);
    setText("kpiValue", currency.format(data.total_stock_value || 0));
    setText("kpiLowStock", data.low_stock_items || 0);
    setText("kpiMovements", data.monthly_stock_movements || 0);
}

async function loadCharts() {
    const stockRows = await getJson("/api/stock-by-category");
    const stock = chartData(stockRows);
    renderChart("stockByCategory", "doughnut", stock.labels, [{
        data: stock.values,
        backgroundColor: palette,
        borderColor: "#ffffff",
        borderWidth: 3,
        hoverOffset: 6,
    }], { cutout: "68%" });

    const valueRows = await getJson("/api/inventory-value-by-category");
    const values = chartData(valueRows);
    renderChart("valueByCategory", "bar", values.labels, [{
        label: "Inventory Value",
        data: values.values,
        backgroundColor: colors.blue,
        borderRadius: 7,
        maxBarThickness: 42,
    }]);

    const topRows = await getJson("/api/top-products-value");
    const top = chartData(topRows);
    renderChart("topProductsValue", "bar", top.labels, [{
        label: "Stock Value",
        data: top.values,
        backgroundColor: colors.tealLight,
        borderRadius: 7,
        maxBarThickness: 28,
    }], { indexAxis: "y" });

    const movementRows = await getJson("/api/monthly-stock-movement");
    renderChart("monthlyMovement", "line", movementRows.map((row) => row.month), [
        {
            label: "Stock In",
            data: movementRows.map((row) => row.stock_in || 0),
            borderColor: colors.teal,
            backgroundColor: "rgba(20, 184, 166, 0.14)",
            pointBackgroundColor: colors.teal,
            pointBorderColor: "#ffffff",
            pointBorderWidth: 2,
            pointRadius: 4,
            fill: true,
            tension: 0.35,
        },
        {
            label: "Stock Out",
            data: movementRows.map((row) => row.stock_out || 0),
            borderColor: colors.red,
            backgroundColor: "rgba(239, 68, 68, 0.12)",
            pointBackgroundColor: colors.red,
            pointBorderColor: "#ffffff",
            pointBorderWidth: 2,
            pointRadius: 4,
            fill: true,
            tension: 0.35,
        },
    ]);

    const supplierRows = await getJson("/api/supplier-product-count");
    const supplier = chartData(supplierRows);
    renderChart("supplierProductCount", "bar", supplier.labels, [{
        label: "Products",
        data: supplier.values,
        backgroundColor: colors.orange,
        borderRadius: 7,
        maxBarThickness: 42,
    }]);
}

function tableMessage(colspan, message) {
    return `<tr><td colspan="${colspan}" class="empty-cell">${message}</td></tr>`;
}

async function loadTables() {
    const lowStock = await getJson("/api/low-stock");
    document.getElementById("lowStockTable").innerHTML = lowStock.length
        ? lowStock.map((row) => `
            <tr>
                <td>${row.sku}</td>
                <td>${row.product_name}</td>
                <td><span class="stock-pill low">${row.current_stock}</span></td>
                <td>${row.reorder_level}</td>
            </tr>
        `).join("")
        : tableMessage(4, "No low stock products.");

    const recent = await getJson("/api/recent-transactions");
    document.getElementById("recentTransactionsTable").innerHTML = recent.length
        ? recent.map((row) => `
            <tr>
                <td>${row.transaction_date}</td>
                <td>${row.product_name}</td>
                <td><span class="tx ${row.transaction_type.toLowerCase()}">${row.transaction_type}</span></td>
                <td>${row.quantity}</td>
            </tr>
        `).join("")
        : tableMessage(4, "No transactions found.");

    const top = await fetch("/api/top-products-table").then((response) => response.json());
    document.getElementById("topProductsTable").innerHTML = top.length
        ? top.map((row) => `
            <tr>
                <td>${row.sku}</td>
                <td>${row.product_name}</td>
                <td>${currency.format(row.stock_value || 0)}</td>
            </tr>
        `).join("")
        : tableMessage(3, "No products found.");
}

async function refreshDashboard() {
    await Promise.all([loadKpis(), loadCharts(), loadTables()]);
}

window.refreshDashboard = refreshDashboard;

document.addEventListener("DOMContentLoaded", () => {
    refreshDashboard().catch((error) => console.error(error));
});
