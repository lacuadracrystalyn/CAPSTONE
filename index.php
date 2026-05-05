<?php
session_start();
require_once 'process/conn.php';
require_once 'process/dashboard_link_helper.php';
$profileLink = 'login-reg/login-page.php';
$linkText = 'Login';
$linkIcon = 'fas fa-sign-in-alt';
$employerType = null;
$user = null; // Initialize $user variable

// Check if user is logged in and account is active
if (isset($_SESSION['userid'])) {
    // Verify account status
    $stmt = $conn->prepare("SELECT type, status FROM users WHERE userid = ?");
    $stmt->bind_param("i", $_SESSION['userid']);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $user = $result->fetch_assoc();

        // Only consider user logged in if status is 'active'
        if ($user['status'] === 'active') {
            $linkText = 'Dashboard';
            $linkIcon = 'fas fa-tachometer-alt';

            if ($user['type'] === 'freelancer') {
                $profileLink = 'pages/freelancer-dashboard.php';
            } elseif ($user['type'] === 'employer') {
                // Check if employer is individual or business
                $stmt2 = $conn->prepare("SELECT em_type FROM em_user WHERE userid = ?");
                $stmt2->bind_param("i", $_SESSION['userid']);
                $stmt2->execute();
                $result2 = $stmt2->get_result();

                if ($result2->num_rows > 0) {
                    $employer = $result2->fetch_assoc();
                    $employerType = $employer['em_type'];

                    // All employer types now use a single dashboard
                    $profileLink = 'pages/employer-dashboard.php';
                } else {
                    // Default to individual employer if no em_user record found
                    $employerType = 'individual';
                    $profileLink = 'pages/employer-dashboard.php';
                }
                $stmt2->close();
            }
        }
    }
    $stmt->close();
}

// After fetching $user and before HTML output we fetch verification status for employers
$isEmployerVerified = true; // default true unless employer and unverified
if ($user && $user['status'] === 'active' && $user['type'] === 'employer') {
    $isEmployerVerified = false; // pessimistic until confirmed
    try {
        // Check em_verify field in em_user table (consistent with employer dashboard logic)
        $verStmt = $conn->prepare("SELECT em_verify FROM em_user WHERE userid = ?");
        if ($verStmt) {
            $verStmt->bind_param("i", $_SESSION['userid']);
            if ($verStmt->execute()) {
                $verRes = $verStmt->get_result();
                if ($verRes && $verRes->num_rows > 0) {
                    $verRow = $verRes->fetch_assoc();
                    $em_verify_value = $verRow['em_verify'];
                    
                    // Same logic as employer dashboard
                    if ($em_verify_value == 1 || $em_verify_value === '1') {
                        $isEmployerVerified = true;
                    } elseif (is_string($em_verify_value)) {
                        $status = strtolower($em_verify_value);
                        $isEmployerVerified = in_array($status, ['approved', 'verified', 'active']);
                    }
                }
            }
            $verStmt->close();
        }
        
        // Fallback to id_verifications table if em_verify is empty
        if (!$isEmployerVerified) {
            $fallbackStmt = $conn->prepare("SELECT verification_status FROM id_verifications WHERE userid = ? ORDER BY submitted_at DESC LIMIT 1");
            if ($fallbackStmt) {
                $fallbackStmt->bind_param("i", $_SESSION['userid']);
                if ($fallbackStmt->execute()) {
                    $fallbackRes = $fallbackStmt->get_result();
                    if ($fallbackRes && $fallbackRes->num_rows > 0) {
                        $fallbackRow = $fallbackRes->fetch_assoc();
                        $isEmployerVerified = ($fallbackRow['verification_status'] === 'approved');
                    }
                }
                $fallbackStmt->close();
            }
        }
    } catch (mysqli_sql_exception $e) {
        // Fail silently; treat as unverified but do not crash
        $isEmployerVerified = false;
    }
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>eHireMoKo - Connecting Freelancers & Clients</title>    <link rel="icon" href="../pics/ehiremoko.png" sizes="32x32" type="image/png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>
    <!-- navbar -->
    <div class="navbar">
        <img src="pics/ehiremoko.png" alt="ehiremoko-logo" class="navbar-logo">
        <div class="navbar-links">
            <a href="#"><i class="fas fa-home"></i> Home</a>
            <?php if (isset($_SESSION['userid']) && $user !== null): ?>
                <?php if (isset($user['type']) && $user['type'] === 'freelancer'): ?>
                    <a href="pages/job-feed-page.php"><i class="fas fa-compass"></i> Explore Feed</a>
                <?php elseif (isset($user['type']) && $user['type'] === 'employer'): ?>
                    <a href="pages/browse-freelancers.php" class="cta-button"><i class="fas fa-users"></i> Browse Freelancers</a>
                <?php endif; ?>
            <?php else: ?>
                <a href="pages/job-feed-page.php"><i class="fas fa-compass"></i> Explore Feed</a>
            <?php endif; ?>

            <!-- Unified Dashboard dropdown using helper -->
            <?php if (isset($_SESSION['userid']) && isset($user['status']) && $user['status'] === 'active'): ?>
                <div class="dashboard-dropdown">
                    <a href="<?php echo htmlspecialchars($dashboardUrl); ?>" class="dropdown-toggle"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                    <div class="dropdown-menu">
                        <?php if ($user['type'] === 'employer' && !$isEmployerVerified): ?>
                            <a href="pages/employer-dashboard.php#verify" style="color:#e0a800;"><i class="fas fa-id-card"></i> Verify Account</a>
                        <?php endif; ?>
                        <a href="pages/messages.php"><i class="fas fa-envelope"></i> Messages</a>
                        <a href="process/logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
                    </div>
                </div>
            <?php else: ?>
                <a href="login-reg/login-page.php"><i class="fas fa-sign-in-alt"></i> Login</a>
            <?php endif; ?>
        </div>
    </div>

    <!-- Modified Hero Section with Video Background -->
    <div class="hero-section">
        <!-- Video Background -->
        <video class="hero-video" autoplay muted loop playsinline>
            <source src="pics/antipolo-2.mp4" type="video/mp4">
            <source src="your-video.webm" type="video/webm">
            Your browser does not support the video tag.
        </video>

        <!-- Content Overlay -->
        <div class="hero-overlay"></div>

        <!-- Hero Content -->
        <div class="hero-content">
            <div class="logo-container">
                <img src="pics/ehiremoko.png" alt="ehiremoko-logo" class="logo">
            </div>
            <h1 class="title-logo">eHireMoKo</h1>
            <p class="hero-description">Your premier destination connecting skilled Filipino freelancers with clients
                seeking quality services. Build your career or find the perfect talent.<br /><br /><b>All in one
                    place.</b></p>
            <div class="question">
                <?php if (isset($_SESSION['userid']) && $user !== null && $user['status'] === 'active'): ?>
                    Welcome back! Ready to continue?
                <?php else: ?>
                    What are you going to be?
                <?php endif; ?>
            </div>
            
            <div class="button-group">
                <?php if (isset($_SESSION['userid']) && $user !== null && $user['status'] === 'active'): ?>
                    <!-- User is logged in - show dashboard button -->
                    <div class="button-group">
                        <?php if ($user['type'] === 'freelancer'): ?>
                            <a href="pages/freelancer-dashboard.php" class="btn btn-freelancer">
                                <i class="fas fa-tachometer-alt"></i> Go to Dashboard
                            </a>
                        <?php elseif ($user['type'] === 'employer'): ?>
                            <a href="pages/employer-dashboard.php" class="btn btn-client">
                                <i class="fas fa-tachometer-alt"></i> Go to Dashboard
                            </a>
                        <?php endif; ?>
                        
                        <!-- Secondary action button based on user type -->
                        <?php if ($user['type'] === 'freelancer'): ?>
                            <a href="pages/job-feed-page.php" class="btn btn-secondary">
                                <i class="fas fa-search"></i> Find Jobs
                            </a>
                        <?php else: ?>
                            <a href="pages/browse-freelancers.php" class="btn btn-secondary">
                                <i class="fas fa-users"></i> Find Freelancers
                            </a>
                        <?php endif; ?>
                    </div>
                <?php else: ?>
                    <!-- User is not logged in - show registration buttons -->
                    <div class="button-group">
                        <a href="login-reg/registration-page.php?role=freelancer" class="btn btn-freelancer">Freelancer</a>
                        <a href="login-reg/registration-page.php?role=employer" class="btn btn-client">Employer</a>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>

    <!-- Information Section -->
    <div class="info-section">
        <h2 class="section-title">What We Offer</h2>
        <div class="info-cards">
            <div class="info-card">
                <i class="fas fa-handshake"></i>
                <h3>Connect with Ease</h3>
                <p>Our platform makes it simple for freelancers and clients to find their perfect match, with a
                    streamlined process designed for efficiency.</p>
            </div>
            <div class="info-card">
                <i class="fas fa-shield-alt"></i>
                <h3>Work Security</h3>
                <p>Work with confidence knowing that all transactions made within our website will be backed
                    accordingly.</p>
            </div>
            <div class="info-card">
                <i class="fas fa-chart-line"></i>
                <h3>Grow Your Business</h3>
                <p>Whether you're a freelancer building a portfolio or a business seeking talent, our tools help you
                    succeed and expand.</p>
            </div>
        </div>
    </div>

    <!-- Assistance Section -->
    <div class="assistance-section">
        <h2 class="section-title">Need Help?</h2>
        <div class="assistance-content">
            <p>We're here to guide you through every step of your journey. Whether you're just getting started or
                looking to maximize your experience, our support team is ready to assist.</p>

            <div class="assistance-buttons">
                <a href="#" class="assistance-btn">
                    <i class="fas fa-question-circle"></i> FAQ
                </a>
                <a href="#" class="assistance-btn">
                    <i class="fas fa-book"></i> Guides
                </a>
                <a href="#" class="assistance-btn">
                    <i class="fas fa-comments"></i> Contact Support
                </a>
                <a href="pages/about.php" class="assistance-btn">
                    <i class="fas fa-info-circle"></i> About Us
                </a>
                <a href="pages/terms.php" class="assistance-btn">
                    <i class="fas fa-file-contract"></i> Terms & Conditions
                </a>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-content">
                <div class="footer-column">
                    <h3 class="footer-brand">eHireMoKo</h3>
                    <p class="footer-text">Connect with our local Filipino freelancers for your business or personal
                        needs. Quality work for your job listings.</p>
                    <div class="social-links">
                        <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>

                <div class="footer-column">
                    <h4 class="footer-heading">For Clients</h4>
                    <ul class="footer-links">
                        <li><a href="#">Find Freelancers</a></li>
                        <li><a href="#">Post Project</a></li>
                        <li><a href="#">Payment Protection</a></li>
                        <li><a href="#">Success Stories</a></li>
                    </ul>
                </div>

                <div class="footer-column">
                    <h4 class="footer-heading">For Freelancers</h4>
                    <ul class="footer-links">
                        <li><a href="#">Find Work</a></li>
                        <li><a href="#">Create Profile</a></li>
                        <li><a href="#">Skills Tests</a></li>
                        <li><a href="#">Post Credentials</a></li>
                    </ul>
                </div>

                <div class="footer-column">
                    <h4 class="footer-heading">Resources</h4>
                    <ul class="footer-links">
                        <li><a href="#">Help & Support</a></li>
                        <li><a href="#">Blog</a></li>
                        <li><a href="#">Community</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                    </ul>
                </div>
            </div>

            <div class="footer-copyright">
                <p>&copy; 2025 eHireMoKo. All rights reserved.</p>
            </div>
        </div>
    </footer>
    <?php
    // Close the database connection at the end of the file
    if (isset($conn) && $conn) {
        $conn->close();
    }
    ?>
    
    <!-- Main JavaScript -->
    <script src="js/main.js"></script>
</body>

</html>