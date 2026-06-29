<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = (String) session.getAttribute("username");
    Integer userId = (Integer) session.getAttribute("userId");
    String fullName = (String) session.getAttribute("fullName");
    if(fullName == null) fullName = username;
    
    com.capturemoments.dao.BookingDAO bookingDAO = new com.capturemoments.dao.BookingDAO();
    List<com.capturemoments.model.Booking> userBookings = bookingDAO.getBookingsByUser(userId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - CaptureMoments</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            background-size: 400% 400%;
            animation: gradientShift 15s ease infinite;
        }
        
        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        
        /* Navigation Bar */
        nav {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #7e22ce 100%);
            padding: 18px 0;
            box-shadow: 0 4px 30px rgba(0,0,0,0.3);
            position: sticky;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
            animation: slideDown 0.6s ease;
        }
        
        @keyframes slideDown {
            from { transform: translateY(-100%); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        
        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 1.5em;
            font-weight: 700;
            background: linear-gradient(45deg, #fff, #ffd700);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            cursor: pointer;
            transition: transform 0.3s;
        }
        
        .logo:hover {
            transform: scale(1.05);
        }
        
        .nav-links {
            display: flex;
            gap: 15px;
            align-items: center;
            list-style: none;
        }
        
        .nav-links a {
            color: rgba(255,255,255,0.9);
            text-decoration: none;
            font-weight: 500;
            cursor: pointer;
            padding: 10px 20px;
            border-radius: 25px;
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
            font-size: 0.95em;
        }
        
        .nav-links a::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(120deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: 0.5s;
        }
        
        .nav-links a:hover::before {
            left: 100%;
        }
        
        .nav-links a:hover {
            background: rgba(255,255,255,0.2);
            transform: translateY(-2px);
        }
        
        .nav-links a.active {
            background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
            color: #1e3c72;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(255,215,0,0.5);
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            background: rgba(255,255,255,0.1);
            padding: 8px 20px;
            border-radius: 30px;
            backdrop-filter: blur(10px);
        }
        
        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #ffd700 0%, #ff6b6b 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
            box-shadow: 0 4px 15px rgba(255,107,107,0.4);
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        
        .username-text {
            color: white;
            font-weight: 600;
            font-size: 0.95em;
        }
        
        .logout-btn {
            background: linear-gradient(135deg, #ff4757 0%, #ff6348 100%);
            color: white;
            padding: 8px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(255,71,87,0.4);
            font-size: 0.9em;
        }
        
        .logout-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255,71,87,0.6);
        }
        
        /* Container */
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        /* Page Sections */
        .page-section {
            display: none;
            animation: fadeInScale 0.6s ease;
        }
        
        .page-section.active {
            display: block;
        }
        
        @keyframes fadeInScale {
            from {
                opacity: 0;
                transform: scale(0.95);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
        
        /* Enhanced Section Headers */
        .section-header {
            text-align: center;
            padding: 50px 40px;
            border-radius: 30px;
            margin-bottom: 40px;
            position: relative;
            overflow: hidden;
            backdrop-filter: blur(20px);
            border: 2px solid rgba(255,255,255,0.2);
        }
        
        .section-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.15) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: particleMove 20s linear infinite;
        }
        
        @keyframes particleMove {
            0% { transform: translate(0, 0); }
            100% { transform: translate(50px, 50px); }
        }
        
        .section-header::after {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, transparent 70%);
            border-radius: 50%;
            top: -150px;
            right: -150px;
            animation: orbFloat 15s ease-in-out infinite;
        }
        
        @keyframes orbFloat {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(-50px, 50px) scale(1.2); }
        }
        
        .section-header h1 {
            font-size: 3em;
            margin-bottom: 15px;
            position: relative;
            z-index: 10;
            color: white;
            text-shadow: 0 0 20px rgba(255,255,255,0.5),
                         0 0 40px rgba(255,255,255,0.3),
                         2px 2px 8px rgba(0,0,0,0.3);
            animation: textGlow 3s ease-in-out infinite;
        }
        
        @keyframes textGlow {
            0%, 100% { text-shadow: 0 0 20px rgba(255,255,255,0.5), 0 0 40px rgba(255,255,255,0.3), 2px 2px 8px rgba(0,0,0,0.3); }
            50% { text-shadow: 0 0 30px rgba(255,255,255,0.8), 0 0 60px rgba(255,255,255,0.5), 2px 2px 8px rgba(0,0,0,0.3); }
        }
        
        .section-header .deco-line {
            width: 100px;
            height: 4px;
            background: linear-gradient(90deg, transparent, white, transparent);
            margin: 15px auto;
            position: relative;
            z-index: 10;
            animation: lineExpand 2s ease-in-out infinite;
        }
        
        @keyframes lineExpand {
            0%, 100% { width: 100px; }
            50% { width: 200px; }
        }
        
        .section-header p {
            font-size: 1.2em;
            position: relative;
            z-index: 10;
            color: rgba(255,255,255,0.95);
            font-weight: 500;
        }
        
        .section-header h1 .emoji {
            display: inline-block;
            font-size: 0.8em;
            animation: bounceEmoji 2s infinite;
        }
        
        @keyframes bounceEmoji {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        
        /* Different colored headers */
        .home-header {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 50%, #667eea 100%);
            box-shadow: 0 15px 60px rgba(79,172,254,0.6),
                        inset 0 0 100px rgba(255,255,255,0.1);
        }
        
        .booking-header {
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 50%, #c471ed 100%);
            box-shadow: 0 15px 60px rgba(168,237,234,0.6),
                        inset 0 0 100px rgba(255,255,255,0.1);
        }
        
        .gallery-header {
            background: linear-gradient(135deg, #ff9a56 0%, #ff6a88 50%, #ff5e62 100%);
            box-shadow: 0 15px 60px rgba(255,154,86,0.6),
                        inset 0 0 100px rgba(255,255,255,0.1);
            border: 3px solid rgba(255,255,255,0.3);
        }
        
        .contact-header {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 50%, #4facfe 100%);
            box-shadow: 0 15px 60px rgba(67,233,123,0.6),
                        inset 0 0 100px rgba(255,255,255,0.1);
            animation: headerPulse 4s ease-in-out infinite;
        }
        
        @keyframes headerPulse {
            0%, 100% { transform: scale(1); box-shadow: 0 15px 60px rgba(67,233,123,0.6); }
            50% { transform: scale(1.01); box-shadow: 0 20px 80px rgba(67,233,123,0.8); }
        }
        
        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s;
            position: relative;
            overflow: hidden;
        }
        
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
        }
        
        .stat-card:nth-child(1)::before { background: linear-gradient(90deg, #667eea, #764ba2); }
        .stat-card:nth-child(2)::before { background: linear-gradient(90deg, #f093fb, #f5576c); }
        .stat-card:nth-child(3)::before { background: linear-gradient(90deg, #4facfe, #00f2fe); }
        .stat-card:nth-child(4)::before { background: linear-gradient(90deg, #43e97b, #38f9d7); }
        
        .stat-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }
        
        .stat-icon {
            font-size: 3em;
            margin-bottom: 15px;
            animation: bounce 2s infinite;
        }
        
        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }
        
        .stat-card h3 {
            font-size: 2em;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .stat-card p {
            color: #666;
            font-size: 1em;
            font-weight: 500;
        }
        
        /* Booking Section */
        .booking-section {
            background: white;
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 15px 50px rgba(0,0,0,0.2);
            max-width: 900px;
            margin: 0 auto;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-group label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 10px;
            font-size: 1em;
        }
        
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 14px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 0.95em;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.15);
            transform: translateY(-2px);
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        /* Package Cards */
        .package-options {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .package-card {
            padding: 25px;
            border-radius: 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.4s;
            border: 3px solid transparent;
            position: relative;
            overflow: hidden;
        }
        
        .package-card:nth-child(1) {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .package-card:nth-child(2) {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .package-card:nth-child(3) {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
        
        .package-card:hover {
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
        }
        
        .package-card.selected {
            border-color: #ffd700;
            box-shadow: 0 15px 50px rgba(255, 215, 0, 0.6);
            animation: glow 1.5s infinite;
        }
        
        @keyframes glow {
            0%, 100% { box-shadow: 0 15px 50px rgba(255, 215, 0, 0.6); }
            50% { box-shadow: 0 20px 60px rgba(255, 215, 0, 0.9); }
        }
        
        .package-card h3 {
            font-size: 1.5em;
            margin-bottom: 12px;
            color: white;
            position: relative;
            z-index: 1;
        }
        
        .package-card p {
            color: rgba(255,255,255,0.9);
            margin-bottom: 12px;
            position: relative;
            z-index: 1;
            font-size: 0.95em;
        }
        
        .package-card .price {
            font-size: 1.8em;
            font-weight: bold;
            color: #ffd700;
            margin-top: 12px;
            position: relative;
            z-index: 1;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        
        .submit-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 16px 40px;
            border: none;
            border-radius: 50px;
            font-size: 1.1em;
            font-weight: 700;
            cursor: pointer;
            width: 100%;
            transition: all 0.4s;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }
        
        .submit-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 50px rgba(102, 126, 234, 0.6);
        }
        
        /* Gallery & Contact */
        .gallery-grid, .contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }
        
        .contact-card {
            background: white;
            border-radius: 20px;
            padding: 35px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s;
        }
        
        .contact-card:hover {
            transform: translateY(-10px) rotate(2deg);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }
        
        .contact-icon {
            font-size: 3em;
            margin-bottom: 15px;
            animation: bounce 2s infinite;
        }
        
        .contact-card h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 1.4em;
        }
        
        .contact-card p {
            color: #666;
            font-size: 1em;
            margin: 6px 0;
        }
        
        .no-content {
            text-align: center;
            padding: 80px 40px;
            background: white;
            border-radius: 25px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        
        .no-content-icon {
            font-size: 4em;
            margin-bottom: 25px;
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-15px); }
        }
        
        .no-content h3 {
            color: #333;
            font-size: 1.8em;
            margin-bottom: 12px;
        }
        
        .no-content p {
            color: #666;
            font-size: 1.1em;
        }
        
        /* Messages */
        .message {
            padding: 18px 25px;
            border-radius: 15px;
            margin-bottom: 25px;
            font-weight: 600;
            animation: slideInLeft 0.5s ease;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            font-size: 0.95em;
        }
        
        @keyframes slideInLeft {
            from {
                transform: translateX(-100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
        
        .success {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            color: white;
        }
        
        .error {
            background: linear-gradient(135deg, #ff4757 0%, #ff6348 100%);
            color: white;
        }
        .gallery-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: 30px;
}

.photo-card {
    background: white;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.12);
    transition: all 0.3s;
    display: flex;
    flex-direction: column;
    align-items: center;
}

.photo-card img {
    width: 100%;
    max-width: 340px;
    height: 220px;
    object-fit: cover;
    display: block;
    margin: 0 auto;
    border-bottom: 1px solid #ececec;
}

.photo-info {
    padding: 18px 20px 12px 20px;
    text-align: left;
    width: 100%;
}
        
        
        /* Responsive */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                gap: 15px;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .section-header h1 {
                font-size: 2em;
            }
            
            .section-header p {
                font-size: 1em;
            }
            
            .booking-section {
                padding: 25px 15px;
            }
            
            .package-options {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav>
        <div class="nav-container">
            <div class="logo" onclick="showSection('home')">📸 CaptureMoments</div>
            <ul class="nav-links">
                <li><a class="active" onclick="showSection('home')">🏠 Home</a></li>
                <li><a onclick="showSection('booking')">📅 Book Now</a></li>
                <li><a onclick="showSection('myBookings')">📋 My Bookings</a></li>
                <li><a onclick="showSection('gallery')">🖼️ Gallery</a></li>
                <li><a onclick="showSection('contact')">📞 Contact</a></li>
            </ul>
            <div class="user-info">
                <div class="avatar"><%= username.substring(0, 1).toUpperCase() %></div>
                <span class="username-text"><%= username %></span>
                <a href="logout.jsp" class="logout-btn">Logout</a>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <!-- Home Section -->
        <div id="homeSection" class="page-section active">
            <div class="section-header home-header">
                <h1><span class="emoji">🎉</span> Welcome, <%= fullName %>!</h1>
                <div class="deco-line"></div>
                <p>Your journey to capturing unforgettable moments starts here</p>
            </div>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">📷</div>
                    <h3>0</h3>
                    <p>Photos Uploaded</p>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">📅</div>
                    <h3><%= bookingDAO.getBookingCountByUser(userId) %></h3>
                    <p>Bookings Made</p>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">⭐</div>
                    <h3>Premium</h3>
                    <p>Member Status</p>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">🎨</div>
                    <h3>Active</h3>
                    <p>Account Status</p>
                </div>
            </div>
        </div>
        
        <!-- Booking Section -->
        <div id="bookingSection" class="page-section">
            <div class="section-header booking-header">
                <h1><span class="emoji">📅</span> Book Your Photoshoot</h1>
                <div class="deco-line"></div>
                <p>Choose your perfect package and let's create magic together</p>
            </div>
            
            <div class="booking-section">
                <% if("success".equals(request.getParameter("msg"))) { %>
                    <div class="message success">✅ Booking submitted successfully! We'll contact you soon.</div>
                <% } %>
                
                <% if("error".equals(request.getParameter("msg"))) { %>
                    <div class="message error">❌ Failed to submit booking. Please try again.</div>
                <% } %>
                
                <form action="bookPhotoshoot" method="post" id="bookingForm">
                    <div class="form-group">
                        <label for="shootType">Type of Photoshoot *</label>
                        <select id="shootType" name="shootType" required>
                            <option value="">Select shoot type</option>
                            <option value="portrait">Portrait Photography</option>
                            <option value="wedding">Wedding Photography</option>
                            <option value="event">Event Photography</option>
                            <option value="product">Product Photography</option>
                            <option value="fashion">Fashion Photography</option>
                            <option value="family">Family Portraits</option>
                            <option value="corporate">Corporate Photography</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label>Select Your Package *</label>
                        <div class="package-options">
                            <div class="package-card" onclick="selectPackage('basic')">
                                <h3>✨ Basic</h3>
                                <p>1 hour session<br>25 edited photos<br>Online delivery</p>
                                <div class="price">₹15,000</div>
                            </div>
                            <div class="package-card" onclick="selectPackage('standard')">
                                <h3>💎 Standard</h3>
                                <p>2 hour session<br>50 edited photos<br>Print + Online</p>
                                <div class="price">₹28,000</div>
                            </div>
                            <div class="package-card" onclick="selectPackage('premium')">
                                <h3>👑 Premium</h3>
                                <p>4 hour session<br>100 edited photos<br>Album + All formats</p>
                                <div class="price">₹45,000</div>
                            </div>
                        </div>
                        <input type="hidden" id="selectedPackage" name="package" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="date">Preferred Date *</label>
                        <input type="date" id="date" name="date" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="location">Location Preference *</label>
                        <input type="text" id="location" name="location" required placeholder="Studio, outdoor, or custom location">
                    </div>
                    
                    <div class="form-group">
                        <label for="message">Additional Requirements</label>
                        <textarea id="message" name="message" rows="4" placeholder="Tell us about your vision and special requirements..."></textarea>
                    </div>
                    
                    <button type="submit" class="submit-btn">🎯 Book Your Session Now</button>
                </form>
            </div>
        </div>
        
        <!-- My Bookings Section -->
        <div id="myBookingsSection" class="page-section">
            <div class="section-header booking-header">
                <h1><span class="emoji">📋</span> My Bookings</h1>
                <div class="deco-line"></div>
                <p>Track all your photoshoot bookings and their status</p>
            </div>
            
            <div style="background: white; border-radius: 25px; padding: 30px; box-shadow: 0 15px 50px rgba(0,0,0,0.2);">
                <%
                    if(userBookings.isEmpty()) {
                %>
                    <div class="no-content">
                        <div class="no-content-icon">📅</div>
                        <h3>No Bookings Yet</h3>
                        <p>You haven't made any bookings. Book your first photoshoot session now!</p>
                    </div>
                <%
                    } else {
                %>
                    <div style="overflow-x: auto;">
                        <table style="width: 100%; border-collapse: collapse;">
                            <thead style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white;">
                                <tr>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Booking ID</th>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Shoot Type</th>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Package</th>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Date</th>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Location</th>
                                    <th style="padding: 15px; text-align: center; font-size: 1em;">Status</th>
                                    <th style="padding: 15px; text-align: left; font-size: 1em;">Booked On</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("dd-MMM-yyyy");
                                    java.text.SimpleDateFormat dateTimeFormat = new java.text.SimpleDateFormat("dd-MMM-yyyy HH:mm");
                                    
                                    for(com.capturemoments.model.Booking booking : userBookings) {
                                        String statusColor = "";
                                        String statusIcon = "";
                                        
                                        if("confirmed".equalsIgnoreCase(booking.getStatus())) {
                                            statusColor = "#43e97b";
                                            statusIcon = "✅";
                                        } else if("pending".equalsIgnoreCase(booking.getStatus())) {
                                            statusColor = "#ffa500";
                                            statusIcon = "⏳";
                                        } else if("cancelled".equalsIgnoreCase(booking.getStatus())) {
                                            statusColor = "#ff4757";
                                            statusIcon = "❌";
                                        } else {
                                            statusColor = "#6c757d";
                                            statusIcon = "❔";
                                        }
                                %>
                                <tr style="border-bottom: 1px solid #e0e0e0;">
                                    <td style="padding: 15px; font-weight: 600; color: #667eea;">#<%= booking.getBookingId() %></td>
                                    <td style="padding: 15px; text-transform: capitalize;"><%= booking.getShootType() %></td>
                                    <td style="padding: 15px; text-transform: capitalize; font-weight: 600;"><%= booking.getPackageType() %></td>
                                    <td style="padding: 15px;"><%= dateFormat.format(booking.getBookingDate()) %></td>
                                    <td style="padding: 15px;"><%= booking.getLocation() %></td>
                                    <td style="padding: 15px; text-align: center;">
                                        <span style="background: <%= statusColor %>; color: white; padding: 6px 14px; border-radius: 20px; font-weight: 600; font-size: 0.9em;">
                                            <%= statusIcon %> <%= booking.getStatus().toUpperCase() %>
                                        </span>
                                    </td>
                                    <td style="padding: 15px; color: #666;"><%= dateTimeFormat.format(booking.getCreatedAt()) %></td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                <%
                    }
                %>
            </div>
        </div>
        
        <!-- Gallery Section -->
 <div id="gallerySection" class="page-section">
    <div class="section-header gallery-header">
        <h1><span class="emoji">🖼️</span> Our Gallery</h1>
        <div class="deco-line"></div>
        <p>Get inspired by some of our favorite moments. See the beauty we can create together!</p>
    </div>
    <div class="gallery-grid">
        <div class="photo-card">
            <img src="sample-photos/p1.jpg" alt="Gallery Sample 1" />
            <div class="photo-info">
                <div class="photo-title">Sunset Wedding</div>
                <div class="photo-description">Golden hour memories captured in style.</div>
                <div class="photo-date">2025</div>
            </div>
        </div>
        <div class="photo-card">
            <img src="sample-photos/p4.jpg" alt="Gallery Sample 2" />
            <div class="photo-info">
                <div class="photo-title">Family Portraits</div>
                <div class="photo-description">Cherished family moments, forever to keep.</div>
                <div class="photo-date">2025</div>
            </div>
        </div>
        <div class="photo-card">
            <img src="sample-photos/p5.jpg" alt="Gallery Sample 3" />
            <div class="photo-info">
                <div class="photo-title">Creative Shoots</div>
                <div class="photo-description">Imagination meets the lens for unique results.</div>
                <div class="photo-date">2025</div>
            </div>
        </div>
        <!-- Add more photo cards as desired -->
    </div>
</div>
        
        
        <!-- Contact Section -->
        <div id="contactSection" class="page-section">
            <div class="section-header contact-header">
                <h1><span class="emoji">📞</span> Get In Touch</h1>
                <div class="deco-line"></div>
                <p>We're here to answer all your questions and bring your vision to life</p>
            </div>
            
            <div class="contact-grid">
                <div class="contact-card">
                    <div class="contact-icon">📧</div>
                    <h3>Email Us</h3>
                    <p>info@capturemoments.com</p>
                    <p>support@capturemoments.com</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">📱</div>
                    <h3>Call Us</h3>
                    <p>+91 98765 43210</p>
                    <p>+91 98765 43211</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">📍</div>
                    <h3>Visit Us</h3>
                    <p>123 Photography Street</p>
                    <p>Vijayawada, AP</p>
                    <p>India - 520001</p>
                </div>
                
                <div class="contact-card">
                    <div class="contact-icon">🕐</div>
                    <h3>Working Hours</h3>
                    <p>Monday - Friday</p>
                    <p>9:00 AM - 6:00 PM</p>
                    <p>Saturday: 10 AM - 4 PM</p>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function showSection(sectionName) {
            document.querySelectorAll('.page-section').forEach(section => {
                section.classList.remove('active');
            });
            
            document.querySelectorAll('.nav-links a').forEach(link => {
                link.classList.remove('active');
            });
            
            const sectionMap = {
                'home': 'homeSection',
                'booking': 'bookingSection',
                'myBookings': 'myBookingsSection',
                'gallery': 'gallerySection',
                'contact': 'contactSection'
            };
            
            if(sectionMap[sectionName]) {
                document.getElementById(sectionMap[sectionName]).classList.add('active');
            }
            
            event.target.classList.add('active');
        }
        
        function selectPackage(packageType) {
            document.querySelectorAll('.package-card').forEach(card => {
                card.classList.remove('selected');
            });
            event.currentTarget.classList.add('selected');
            document.getElementById('selectedPackage').value = packageType;
        }
        
        const today = new Date().toISOString().split('T')[0];
        document.getElementById('date').min = today;
        
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            const selectedPackage = document.getElementById('selectedPackage').value;
            if(!selectedPackage) {
                e.preventDefault();
                alert('Please select a package!');
                return false;
            }
        });
    </script>
</body>
</html>