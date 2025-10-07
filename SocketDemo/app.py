from flask import Flask
from flask_socketio import SocketIO
from datetime import datetime
app = Flask(__name__)
app.config['SECRET_KEY'] = 'secret!'
socketio = SocketIO(app, cors_allowed_origins="*")


@socketio.on('connect')
def handle_connect():
    print("Client connected")


@socketio.on('chatMessage')
def handle_message(data):
    username = data.get("username", "Unknown")
    msg = data.get("message", "")
    timestamp = datetime.now().isoformat()
    full_data = {"username": username, "message": msg,"timestamp": timestamp}

    print("Received:", full_data)

    # Emit to all connected clients
    socketio.emit("chatMessage", full_data)


@socketio.on('disconnect')
def handle_disconnect():
    print("Client disconnected")


if __name__ == '__main__':
    socketio.run(app, host='0.0.0.0', port=5050, allow_unsafe_werkzeug=True)
