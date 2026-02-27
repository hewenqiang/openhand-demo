#!/bin/bash

set -e

echo "=== Content Validation Tests ==="
echo ""

# Test detailed content requirements
echo "Test: Validating FAQ answers have substantial content..."

# Check that each FAQ answer has meaningful content (more than 50 characters)
FAQ_ANSWERS=$(grep -A 5 '<div class="faq-answer">' ./index.html | grep -o '<p>.*</p>' | sed 's/<[^>]*>//g')

while IFS= read -r answer; do
    if [ ${#answer} -lt 50 ]; then
        echo "ERROR: FAQ answer too short: $answer"
        exit 1
    fi
done <<< "$FAQ_ANSWERS"

echo "✓ All FAQ answers have substantial content"
echo ""

# Check for proper meta tags
echo "Test: Checking meta tags..."
if ! grep -q '<meta charset="UTF-8">' ./index.html; then
    echo "ERROR: Missing charset meta tag"
    exit 1
fi

if ! grep -q '<meta name="viewport"' ./index.html; then
    echo "ERROR: Missing viewport meta tag"
    exit 1
fi
echo "✓ Meta tags present"
echo ""

# Check CSS transitions and animations
echo "Test: Checking CSS animations and transitions..."
if ! grep -q "transition:" ./styles.css; then
    echo "ERROR: Missing CSS transitions"
    exit 1
fi

if ! grep -q "animation:" ./styles.css; then
    echo "ERROR: Missing CSS animations"
    exit 1
fi
echo "✓ CSS animations and transitions included"
echo ""

# Check accessibility features
echo "Test: Checking accessibility features..."
if ! grep -q "user-select:" ./styles.css; then
    echo "ERROR: Missing user-select styling"
    exit 1
fi

if ! grep -q "cursor: pointer" ./styles.css; then
    echo "ERROR: Missing cursor pointer for interactive elements"
    exit 1
fi
echo "✓ Accessibility features included"
echo ""

# Verify project description in header
echo "Test: Checking header content..."
if ! grep -q "<h1>Welcome to Our Project</h1>" ./index.html; then
    echo "ERROR: Missing or incorrect h1 heading"
    exit 1
fi

if ! grep -q "Find answers to commonly asked questions" ./index.html; then
    echo "ERROR: Missing header description"
    exit 1
fi
echo "✓ Header content is correct"
echo ""

echo "✓ ALL CONTENT VALIDATION TESTS PASSED!"
exit 0