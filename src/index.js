const app = document.getElementById("app");

function init() {
  const title = document.createElement("h1");
  title.textContent = "Docker Multi-Stage App 🚀";

  const text = document.createElement("p");
  text.textContent =
    "This app is built with esbuild inside Docker and served via Nginx.";

  const btn = document.createElement("button");
  btn.textContent = "Click me";

  btn.addEventListener("click", () => {
    alert("Hello from Docker container!");
  });

  app.appendChild(title);
  app.appendChild(text);
  app.appendChild(btn);
}

init();