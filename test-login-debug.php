<?php
// Login Debug Script
// This script helps diagnose login issues
require_once 'process/conn.php';

echo "<h2>Login Debug Tool</h2>";
echo "<p>This will help diagnose your login issue.</p>";

// Get email from URL parameter
$test_email = isset($_GET['email']) ? $_GET['email'] : '';

if (!empty($test_email)) {
    $email = $conn->real_escape_string($test_email);
    
    echo "<h3>Checking account: " . htmlspecialchars($email) . "</h3>";
    
    $sql = "SELECT userid, email, fname, lname, type, status, LENGTH(pass) as pass_length, 
            LEFT(pass, 20) as pass_preview FROM users WHERE email='$email'";
    $result = $conn->query($sql);
    
    if ($result && $result->num_rows > 0) {
        $user = $result->fetch_assoc();
        
        echo "<div style='background: #f0f0f0; padding: 15px; margin: 10px 0; border-radius: 5px;'>";
        echo "<strong>Account Found!</strong><br><br>";
        echo "<strong>User ID:</strong> " . $user['userid'] . "<br>";
        echo "<strong>Name:</strong> " . htmlspecialchars($user['fname'] . ' ' . $user['lname']) . "<br>";
        echo "<strong>Email:</strong> " . htmlspecialchars($user['email']) . "<br>";
        echo "<strong>Type:</strong> " . htmlspecialchars($user['type']) . "<br>";
        echo "<strong>Status:</strong> " . htmlspecialchars($user['status']) . "<br>";
        echo "<strong>Password Length:</strong> " . $user['pass_length'] . " characters<br>";
        echo "<strong>Password Preview:</strong> " . htmlspecialchars($user['pass_preview']) . "...<br>";
        
        // Check if password is hashed
        if ($user['pass_length'] >= 60) {
            echo "<strong style='color: green;'>✓ Password appears to be properly hashed</strong><br>";
        } else {
            echo "<strong style='color: red;'>✗ WARNING: Password might NOT be hashed! (Length: " . $user['pass_length'] . ")</strong><br>";
            echo "<p style='color: red;'>This could be why login is failing. Passwords should be hashed with bcrypt (60+ characters).</p>";
        }
        
        // Check status
        if ($user['status'] !== 'active') {
            echo "<strong style='color: orange;'>⚠ Account status is: " . htmlspecialchars($user['status']) . "</strong><br>";
            echo "<p>Only 'active' accounts can log in.</p>";
        }
        
        echo "</div>";
        
        // Test password section
        echo "<div style='background: #e3f2fd; padding: 15px; margin: 10px 0; border-radius: 5px;'>";
        echo "<h4>Test Password</h4>";
        echo "<form method='POST'>";
        echo "Email: <input type='email' name='test_email' value='" . htmlspecialchars($email) . "' readonly style='padding: 5px; width: 250px;'><br><br>";
        echo "Password: <input type='password' name='test_pass' placeholder='Enter password' style='padding: 5px; width: 250px;'><br><br>";
        echo "<button type='submit' name='test_login' style='padding: 8px 20px; background: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer;'>Test Login</button>";
        echo "</form>";
        echo "</div>";
        
    } else {
        echo "<div style='background: #ffebee; padding: 15px; margin: 10px 0; border-radius: 5px; color: red;'>";
        echo "<strong>✗ No account found with email:</strong> " . htmlspecialchars($email);
        echo "</div>";
    }
} else {
    echo "<div style='background: #fff3e0; padding: 15px; margin: 10px 0; border-radius: 5px;'>";
    echo "<h3>Enter Email to Check</h3>";
    echo "<form method='GET'>";
    echo "Email: <input type='email' name='email' placeholder='your@email.com' style='padding: 5px; width: 250px;' required><br><br>";
    echo "<button type='submit' style='padding: 8px 20px; background: #2196F3; color: white; border: none; border-radius: 4px; cursor: pointer;'>Check Account</button>";
    echo "</form>";
    echo "</div>";
}

// Handle password test
if (isset($_POST['test_login'])) {
    $test_email = $conn->real_escape_string($_POST['test_email']);
    $test_pass = $_POST['test_pass']; // Don't escape this one, we need it raw for verification
    
    $sql = "SELECT * FROM users WHERE email='$test_email'";
    $result = $conn->query($sql);
    
    if ($result && $result->num_rows > 0) {
        $user = $result->fetch_assoc();
        
        echo "<div style='background: #f5f5f5; padding: 15px; margin: 10px 0; border-radius: 5px; border: 2px solid #333;'>";
        echo "<h3>Password Test Result</h3>";
        
        // Test with password_verify
        if (password_verify($test_pass, $user['pass'])) {
            echo "<strong style='color: green; font-size: 18px;'>✓ PASSWORD CORRECT!</strong><br>";
            echo "<p>The password verification works. If login still fails, check:</p>";
            echo "<ul>";
            echo "<li>Account status (must be 'active')</li>";
            echo "<li>Session configuration</li>";
            echo "<li>Redirect URLs in login.php</li>";
            echo "</ul>";
        } else {
            echo "<strong style='color: red; font-size: 18px;'>✗ PASSWORD INCORRECT!</strong><br>";
            echo "<p>Possible reasons:</p>";
            echo "<ul>";
            echo "<li>Wrong password entered</li>";
            echo "<li>Password in database is not properly hashed</li>";
            echo "<li>Password was changed/corrupted in database</li>";
            echo "</ul>";
            
            // Check if password looks unhashed
            if (strlen($user['pass']) < 60) {
                echo "<p style='color: red;'><strong>Issue detected:</strong> Password in database is only " . strlen($user['pass']) . " characters. ";
                echo "It should be 60+ characters if properly hashed.</p>";
                echo "<p><strong>Solution:</strong> The password needs to be re-hashed. You can either:</p>";
                echo "<ul>";
                echo "<li>Create a new account with proper password hashing</li>";
                echo "<li>Or contact admin to reset your password</li>";
                echo "</ul>";
            }
        }
        
        echo "</div>";
    }
}

echo "<hr>";
echo "<p style='color: #666; font-size: 12px;'>Debug script location: test-login-debug.php</p>";
echo "<p style='color: #666; font-size: 12px;'><strong>Security Note:</strong> Delete this file after debugging!</p>";
?>
