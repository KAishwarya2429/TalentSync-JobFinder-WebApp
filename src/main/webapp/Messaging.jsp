<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Messaging | JobFinder</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap and Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Styling -->
    <style>
        :root {
            --linkedin-blue: #0073b1;
            --light-bg: #f3f6f8;
            --hover-bg: #e6f0f8;
            --message-bg: #e8f4fb;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--light-bg);
        }

        .navbar {
            background-color: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            padding: 0.5rem 1rem;
        }

        .navbar-brand {
            color: var(--linkedin-blue);
            font-weight: bold;
            font-size: 1.5rem;
        }

        .navbar-nav .nav-link {
            color: #555;
            font-size: 14px;
            text-align: center;
        }

        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            color: var(--linkedin-blue);
        }

        .messaging-container {
            display: flex;
            height: calc(100vh - 70px);
        }

        .messaging-sidebar, .messaging-chat-box, .messaging-right-panel {
            background-color: #fff;
            overflow-y: auto;
        }

        .messaging-sidebar {
            width: 25%;
            border-right: 1px solid #ccc;
            padding: 15px;
        }

        .messaging-chat-box {
            width: 50%;
            display: flex;
            flex-direction: column;
            padding: 20px;
            border-right: 1px solid #ccc;
        }

        .messaging-right-panel {
            width: 25%;
            padding: 20px;
        }

        .messaging-chat-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            border-radius: 10px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .messaging-chat-item:hover,
        .messaging-chat-item.active {
            background-color: var(--hover-bg);
        }

        .messaging-chat-item img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
        }

        .messaging-chat-header {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .messaging-messages {
            flex: 1;
            overflow-y: auto;
            padding-right: 5px;
        }

        .messaging-message {
            margin-bottom: 15px;
        }

        .messaging-message .sender {
            font-weight: 600;
        }

        .messaging-message .text {
            background-color: var(--message-bg);
            padding: 10px;
            border-radius: 10px;
            display: inline-block;
            margin-top: 3px;
        }

        .timestamp {
            font-size: 12px;
            color: #999;
            margin-top: 2px;
        }

        .messaging-chat-footer {
            border-top: 1px solid #ccc;
            padding-top: 10px;
        }

        .messaging-chat-footer textarea {
            width: 100%;
            height: 70px;
            border-radius: 10px;
            border: 1px solid #ccc;
            padding: 10px;
            resize: none;
        }

        .messaging-suggested-msgs button {
            background-color: #eef3f8;
            border: none;
            border-radius: 20px;
            padding: 6px 14px;
            margin-right: 8px;
            margin-top: 5px;
            cursor: pointer;
        }

        .messaging-right-panel button {
            background-color: var(--linkedin-blue);
            color: #fff;
            border: none;
            border-radius: 20px;
            padding: 10px 20px;
            margin-top: 10px;
        }

        @media (max-width: 768px) {
            .messaging-container {
                flex-direction: column;
            }

            .messaging-sidebar, .messaging-chat-box, .messaging-right-panel {
                width: 100%;
                height: auto;
            }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand" href="home.jsp">TalentSync</a>
        <form class="d-flex me-auto ms-3 w-50">
            <input class="form-control" type="search" placeholder="Search jobs, people...">
        </form>
        <ul class="navbar-nav">
            <li class="nav-item mx-2"><a class="nav-link" href="home.jsp"><i class="bi bi-house-door-fill"></i><br>Home</a></li>
            <li class="nav-item mx-2"><a class="nav-link" href="network.jsp"><i class="bi bi-people-fill"></i><br>Network</a></li>
            <li class="nav-item mx-2"><a class="nav-link" href="jobs.jsp"><i class="bi bi-briefcase-fill"></i><br>Jobs</a></li>
            <li class="nav-item mx-2"><a class="nav-link active" href="messaging.jsp"><i class="bi bi-chat-dots-fill"></i><br>Messaging</a></li>
            <li class="nav-item mx-2"><a class="nav-link" href="notifications.jsp"><i class="bi bi-bell-fill"></i><br>Notifications</a></li>
            <li class="nav-item mx-2"><a class="nav-link" href="me.jsp"><img src="uploads/aishuprofile1.jpg" class="rounded-circle" width="28" height="28"><br>Me</a></li>
        </ul>
    </div>
</nav>

<!-- Main Messaging Layout -->
<div class="messaging-container">
    <!-- Sidebar -->
    <div class="messaging-sidebar">
        <h6 class="mb-3">Chats</h6>
        <input type="text" class="form-control mb-3" placeholder="Search messages">
        <div class="messaging-chat-item active" onclick="loadChat(event, 'Omkar Sake', 'Hi there!')">
            <img src="profile1.jpg" alt="Omkar">
            <div>
                <div><strong>Omkar Sake</strong></div>
                <div class="text-muted small">Hi there!</div>
            </div>
        </div>
        <div class="messaging-chat-item" onclick="loadChat(event, 'Credex Pvt Ltd', 'Freelancing opportunity')">
            <img src="profile2.jpg" alt="Credex">
            <div>
                <div><strong>Credex Pvt Ltd</strong></div>
                <div class="text-muted small">Freelancing opportunity</div>
            </div>
        </div>
        <div class="messaging-chat-item" onclick="loadChat(event, 'OutlierAI', 'Data manage')">
            <img src="profile3.jpg" alt="OutlierAI">
            <div>
                <div><strong>OutlierAI</strong></div>
                <div class="text-muted small">Data manage</div>
            </div>
        </div>
        <div class="messaging-chat-item" onclick="loadChat(event, 'Fateh Education', 'Scholarship update!')">
            <img src="profile4.jpg" alt="Fateh">
            <div>
                <div><strong>Fateh Education</strong></div>
                <div class="text-muted small">Scholarship update!</div>
            </div>
        </div>
    </div>

    <!-- Chat Box -->
    <div class="messaging-chat-box">
        <div class="messaging-chat-header" id="chat-header">Sumit Shah · JP Morgan</div>
        <div class="messaging-messages" id="chat-messages">
            <div class="messaging-message">
                <div class="sender">Sumit:</div>
                <div class="text">Hi there!</div>
                <div class="timestamp">10:00 AM</div>
            </div>
        </div>

        <div class="messaging-chat-footer">
            <div class="messaging-suggested-msgs">
                <button type="button" onclick="sendMessage('Hi!')">Hi!</button>
                <button type="button" onclick="sendMessage('How are you?')">How are you?</button>
                <button type="button" onclick="sendMessage('Available for call?')">Available for call?</button>
            </div>
            <form id="message-form" action="UserController" method="post" onsubmit="return submitMessageForm()">
                <textarea id="message-input" placeholder="Write a message..." name="displayMessage"></textarea>
                <input type="hidden" name="message" id="hidden-message-input">
                <input type="hidden" name="sender_id" value="1">
                <input type="hidden" name="receiver_id" value="2">
                <button type="submit" class="btn btn-primary mt-2 float-end">Send</button>
            </form>
        </div>
    </div>

    <!-- Right Panel -->
    <div class="messaging-right-panel">
        <h6>Promoted</h6>
        <p><strong>Infosys Careers</strong></p>
        <p>Aishwarya, connect with recruiters at Infosys and apply early!</p>
        <button>Follow</button>
    </div>
</div>

<!-- JS -->
<script>
    function escapeHTML(str) {
        return str.replace(/[&<>"']/g, m => ({
            '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#039;'
        })[m]);
    }

    function loadChat(event, name, message) {
        document.getElementById("chat-header").textContent = name;
        document.getElementById("chat-messages").innerHTML = `
            <div class="messaging-message">
                <div class="sender">${escapeHTML(name)}:</div>
                <div class="text">${escapeHTML(message)}</div>
                <div class="timestamp">${new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}</div>
            </div>`;
        document.querySelectorAll('.messaging-chat-item').forEach(item => item.classList.remove('active'));
        event.currentTarget.classList.add('active');
    }

    function sendMessage(msg) {
        const chatBox = document.getElementById("chat-messages");
        const timestamp = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
        chatBox.innerHTML += `
            <div class="messaging-message">
                <div class="sender">You:</div>
                <div class="text">${escapeHTML(msg)}</div>
                <div class="timestamp">${timestamp}</div>
            </div>`;
        chatBox.scrollTop = chatBox.scrollHeight;
    }

    function submitMessageForm() {
        const input = document.getElementById("message-input");
        const text = input.value.trim();
        if (!text) {
            alert("Please enter a message.");
            return false;
        }
        sendMessage(text);
        document.getElementById("hidden-message-input").value = text;
        input.value = "";
        return true;
    }

    document.addEventListener('DOMContentLoaded', () => {
        document.getElementById("message-input").addEventListener("keydown", function (e) {
            if (e.key === "Enter" && !e.shiftKey) {
                e.preventDefault();
                submitMessageForm();
            }
        });
    });
</script>

</body>
</html>
