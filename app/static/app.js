const API = ""; // mismo origen (Flask sirve API y página)

async function load() {
  const r = await fetch(API + "/tasks");
  const data = await r.json();
  const ul = document.getElementById("list");
  ul.innerHTML = "";
  data.forEach(t => {
    const li = document.createElement("li");
    li.innerHTML = `
      <button title="Completar" onclick="toggle(${t.id})">${t.done ? "✅" : "⬜"}</button>
      <span class="${t.done ? "done" : ""}">${escapeHtml(t.title)}</span>
      <button title="Eliminar" onclick="delTask(${t.id})">🗑️</button>
    `;
    ul.appendChild(li);
  });
}

async function toggle(id) {
  await fetch(API + "/tasks/" + id + "/toggle", { method: "POST" });
  load();
}

async function delTask(id) {
  await fetch(API + "/tasks/" + id, { method: "DELETE" });
  load();
}

document.getElementById("f").addEventListener("submit", async (e) => {
  e.preventDefault();
  const input = document.getElementById("title");
  const title = input.value.trim();
  if (!title) return;
  await fetch(API + "/tasks", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ title }),
  });
  input.value = "";
  load();
});

// Seguridad básica para texto
function escapeHtml(s) {
  return s.replace(/[&<>"']/g, m => ({
    "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"
  }[m]));
}

load();
