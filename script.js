
const USERS_KEY = "sms_users";
const SESSION_KEY = "sms_current_user";

function getUsers() {
    return JSON.parse(localStorage.getItem(USERS_KEY) || "[]");
}

// Registration
const registerForm = document.getElementById("registerForm");

if (registerForm) {
    registerForm.addEventListener("submit", function (e) {
        e.preventDefault();

        const name = document.getElementById("registerName").value.trim();
        const email = document.getElementById("registerEmail").value.trim().toLowerCase();
        const password = document.getElementById("registerPassword").value;
        const message = document.getElementById("registerMessage");

        const users = getUsers();

        if (users.some(user => user.email === email)) {
            message.textContent = "Email already registered. Please login.";
            return;
        }

        users.push({ name, email, password });

        localStorage.setItem(USERS_KEY, JSON.stringify(users));

        message.textContent = "Account created successfully! Please login.";

        setTimeout(() => {
            window.location.href = "login.html";
        }, 1000);
    });
}

// Login
const loginForm = document.getElementById("loginForm");

if (loginForm) {
    loginForm.addEventListener("submit", function (e) {
        e.preventDefault();

        const email = document.getElementById("loginEmail").value.trim().toLowerCase();
        const password = document.getElementById("loginPassword").value;
        const message = document.getElementById("loginMessage");

        const users = getUsers();

        const user = users.find(
            item => item.email === email && item.password === password
        );

        if (!user) {
            message.textContent = "Invalid email or password.";
            return;
        }

        localStorage.setItem(SESSION_KEY, JSON.stringify({
            name: user.name,
            email: user.email
        }));

        window.location.href = "dashboard.html";
    });
}

// Dashboard greeting
const greeting = document.getElementById("userGreeting");

if (greeting) {
    const currentUser = JSON.parse(
        localStorage.getItem(SESSION_KEY) || "null"
    );

    if (!currentUser) {
        window.location.href = "login.html";
    } else {
        greeting.textContent = "Welcome, " + currentUser.name;
    }
}

// Logout
const logoutBtn = document.getElementById("logoutBtn");

if (logoutBtn) {
    logoutBtn.addEventListener("click", function () {
        localStorage.removeItem(SESSION_KEY);
        window.location.href = "login.html";
    });
}
