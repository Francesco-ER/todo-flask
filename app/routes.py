from flask import Blueprint, request, jsonify
from . import db
from .models import Task
from flask import render_template


bp = Blueprint("api", __name__)

@bp.get("/")
def home_page():
    return render_template("index.html")

@bp.get("/health")
def health():
    return {"status": "ok"}

@bp.get("/tasks")
def list_tasks():
    tasks = Task.query.order_by(Task.id.desc()).all()
    return jsonify([{"id":t.id,"title":t.title,"done":t.done} for t in tasks])

@bp.post("/tasks")
def create_task():
    data = request.get_json() or {}
    title = (data.get("title") or "").strip()
    if not title:
        return {"error":"title required"}, 400
    t = Task(title=title)
    db.session.add(t); db.session.commit()
    return {"id":t.id,"title":t.title,"done":t.done}, 201

@bp.post("/tasks/<int:task_id>/toggle")
def toggle_task(task_id):
    t = Task.query.get_or_404(task_id)
    t.done = not t.done
    db.session.commit()
    return {"id":t.id,"done":t.done}

@bp.delete("/tasks/<int:task_id>")
def delete_task(task_id):
    t = Task.query.get_or_404(task_id)
    db.session.delete(t); db.session.commit()
    return {"ok": True}
