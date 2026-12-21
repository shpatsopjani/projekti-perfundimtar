const products = [
    { id: 1, name: "Sanduiç", price: 1.50, emoji: "🥪" },
    { id: 2, name: "Pizza", price: 2.00, emoji: "🍕" },
    { id: 3, name: "Hamburger", price: 2.50, emoji: "🍔" },
    { id: 4, name: "Tost", price: 1.20, emoji: "🥪" },
    { id: 5, name: "Ujë", price: 0.50, emoji: "💧" },
    { id: 6, name: "Lëng", price: 1.00, emoji: "🧃" },
    { id: 7, name: "Mollë", price: 0.40, emoji: "🍎" },
    { id: 8, name: "Kroasan", price: 0.80, emoji: "🥐" }
];

let cart = [];

function showProducts() {
    const container = document.getElementById("products");

    container.innerHTML = products.map(product => `
        <div class="product">
            <div class="food">${product.emoji}</div>
            <h3>${product.name}</h3>
            <div class="price">${product.price.toFixed(2)} €</div>
            <button class="btn"
                onclick="addToCart(${product.id})">
                Shto në shportë
            </button>
        </div>
    `).join("");
}

function addToCart(id) {
    const product = products.find(p => p.id === id);
    const existing = cart.find(p => p.id === id);

    if (existing) {
        existing.quantity++;
    } else {
        cart.push({
            ...product,
            quantity: 1
        });
    }

    showCart();
}

function removeFromCart(id) {
    cart = cart.filter(product => product.id !== id);
    showCart();
}

function showCart() {
    const container = document.getElementById("cart");
    let total = 0;

    if (cart.length === 0) {
        container.innerHTML = "Shporta është e zbrazët.";
    } else {
        container.innerHTML = cart.map(product => {
            const subtotal = product.price * product.quantity;
            total += subtotal;

            return `
                <div class="cart-item">
                    <span>
                        ${product.emoji} ${product.name}
                        x ${product.quantity}
                    </span>

                    <span>${subtotal.toFixed(2)} €</span>

                    <button class="remove"
                        onclick="removeFromCart(${product.id})">
                        Fshi
                    </button>
                </div>
            `;
        }).join("");
    }

    document.getElementById("total").innerText =
        "Totali: " + total.toFixed(2) + " €";
}

function placeOrder() {
    const name = document.getElementById("studentName").value.trim();
    const message = document.getElementById("message");

    if (name === "") {
        message.innerText = "Ju lutem shkruani emrin!";
        return;
    }

    if (cart.length === 0) {
        message.innerText = "Ju lutem zgjidhni një produkt!";
        return;
    }

    let total = cart.reduce(
        (sum, product) =>
            sum + product.price * product.quantity, 0
    );

    const order = {
        student: name,
        products: cart.map(p => ({...p})),
        total: total,
        date: new Date().toLocaleString("sq-AL")
    };

    let orders = JSON.parse(
        localStorage.getItem("orders") || "[]"
    );

    orders.push(order);

    localStorage.setItem("orders", JSON.stringify(orders));

    message.innerText =
        "Porosia u regjistrua me sukses, " + name +
        "! Totali: " + total.toFixed(2) + " €";

    cart = [];
    showCart();

    document.getElementById("studentName").value = "";
}

showProducts();
showCart();