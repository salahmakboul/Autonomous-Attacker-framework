#!/usr/bin/env python3
"""Autonomous Attacker – Flask + SocketIO GUI"""
from flask import Flask, render_template_string, jsonify
from flask_socketio import SocketIO, emit
import subprocess
import threading

app = Flask(__name__)
socketio = SocketIO(app)

HTML = """
<!doctype html>
<title>Autonomous Attacker</title>
<script src="https://cdn.socket.io/4.5.4/socket.io.min.js"></script>
<script>
  const socket = io();
  function startScan(){ socket.emit('start_scan'); }
  socket.on('log', msg => { document.getElementById('log').innerHTML += '<br>' + msg; });
</script>
<button onclick="startScan()">Start Full Scan</button>
<div id="log"></div>
"""

@app.route('/')
def index():
    return render_template_string(HTML)

@socketio.on('start_scan')
def handle_scan():
    emit('log', 'Scan started...')
    # In production, launch scanner.wifi_scanner in a thread and emit results
    threading.Thread(target=lambda: emit('log', 'Simulated scan complete')).start()

def run_gui():
    print("Launching GUI on http://127.0.0.1:5000")
    socketio.run(app, host='127.0.0.1', port=5000)

if __name__ == "__main__":
    run_gui()
