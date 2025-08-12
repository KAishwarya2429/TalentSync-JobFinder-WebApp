<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Recruiter Notifications</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Montserrat&display=swap')
	;

body {
	font-family: 'Montserrat', sans-serif;
	background-color: #f3f6f8;
	margin: 0;
	padding: 20px;
}

.container {
	max-width: 720px;
	margin: 30px auto;
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	padding: 30px 40px;
}

h2 {
	color: #0073b1;
	margin-bottom: 25px;
	font-weight: 700;
	font-size: 1.8rem;
	text-align: center;
}

.notification-list {
	list-style: none;
	padding: 0;
	margin: 0;
}

.notification-item {
	border-bottom: 1px solid #e0e6eb;
	padding: 15px 0;
	display: flex;
	justify-content: space-between;
	align-items: center;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

.notification-item:last-child {
	border-bottom: none;
}

.notification-item:hover {
	background-color: #f0f7fc;
}

.notification-content {
	max-width: 85%;
}

.notification-message {
	font-size: 1rem;
	color: #2d2d2d;
	margin: 0 0 4px 0;
	line-height: 1.3;
}

.notification-timestamp {
	font-size: 0.8rem;
	color: #7a8a99;
}

/* Highlight unread notifications */
.notification-item.unread .notification-message {
	font-weight: 700;
	color: #005582;
}

/* Mark read/unread icons */
.notification-status {
	width: 14px;
	height: 14px;
	border-radius: 50%;
	flex-shrink: 0;
	margin-left: 12px;
}

.notification-item.unread .notification-status {
	background-color: #0073b1;
}

.notification-item.read .notification-status {
	background-color: transparent;
	border: 1.5px solid #cfd8dc;
}

/* No notifications message */
.no-notifications {
	text-align: center;
	color: #7a8a99;
	font-style: italic;
	padding: 40px 0;
	font-size: 1.1rem;
}
</style>
</head>
<body>
	<div class="container">
		<h2>Your Notifications</h2>

		<c:choose>
			<c:when test="${not empty notifications}">
				<ul class="notification-list">
					<c:forEach var="note" items="${notifications}">
						<li class="notification-item ${note.read ? 'read' : 'unread'}"
							onclick="markAsRead('${note.id}')">
							<div class="notification-content">
								<p class="notification-message">${note.message}</p>
								<span class="notification-timestamp">${note.timestamp}</span>
							</div>
							<div class="notification-status"
								title="${note.read ? 'Read' : 'Unread'}"></div>
						</li>
					</c:forEach>
				</ul>
			</c:when>
			<c:otherwise>
				<p class="no-notifications">You have no notifications at the
					moment.</p>
			</c:otherwise>
		</c:choose>
	</div>

	<script>
    function markAsRead(notificationId) {
        fetch('MarkNotificationReadServlet?id=' + notificationId, { method: 'POST' })
            .then(response => {
                if (response.ok) {
                    location.reload();
                } else {
                    alert('Failed to mark notification as read.');
                }
            })
            .catch(() => alert('Error marking notification as read.'));
    }
</script>
</body>
</html>
