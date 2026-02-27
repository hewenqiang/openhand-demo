#!/bin/bash

set -e

echo "=== Starting Test Validation ==="
echo ""

# Test 1: Check if all files exist
echo "Test 1: Checking if all required files exist..."
if [ ! -f "./index.html" ]; then
    echo "ERROR: index.html not found"
    exit 1
fi

if [ ! -f "./styles.css" ]; then
    echo "ERROR: styles.css not found"
    exit 1
fi

if [ ! -f "./script.js" ]; then
    echo "ERROR: script.js not found"
    exit 1
fi
echo "✓ All files exist"
echo ""

# Test 2: Validate HTML structure
echo "Test 2: Validating HTML structure..."
if ! grep -q "<!DOCTYPE html>" ./index.html; then
    echo "ERROR: Missing DOCTYPE declaration"
    exit 1
fi

if ! grep -q "<title>Project - FAQ</title>" ./index.html; then
    echo "ERROR: Missing or incorrect title"
    exit 1
fi

if ! grep -q '<link rel="stylesheet" href="styles.css">' ./index.html; then
    echo "ERROR: Missing stylesheet link"
    exit 1
fi

if ! grep -q '<script src="script.js"></script>' ./index.html; then
    echo "ERROR: Missing script tag"
    exit 1
fi
echo "✓ HTML structure is valid"
echo ""

# Test 3: Check for FAQ section elements
echo "Test 3: Checking FAQ section elements..."
if ! grep -q '<section class="faq-section">' ./index.html; then
    echo "ERROR: Missing FAQ section"
    exit 1
fi

if ! grep -q "<h2>Frequently Asked Questions</h2>" ./index.html; then
    echo "ERROR: Missing FAQ heading"
    exit 1
fi
echo "✓ FAQ section exists"
echo ""

# Test 4: Validate details/summary accordion elements
echo "Test 4: Validating accordion structure..."
DETAILS_COUNT=$(grep -c '<details class="faq-item">' ./index.html || echo 0)
SUMMARY_COUNT=$(grep -c '<summary>' ./index.html || echo 0)

if [ "$DETAILS_COUNT" -lt 3 ]; then
    echo "ERROR: Expected at least 3 FAQ items (details elements), found $DETAILS_COUNT"
    exit 1
fi

if [ "$SUMMARY_COUNT" -lt 3 ]; then
    echo "ERROR: Expected at least 3 summary elements, found $SUMMARY_COUNT"
    exit 1
fi

if ! grep -q '<div class="faq-answer">' ./index.html; then
    echo "ERROR: Missing faq-answer div"
    exit 1
fi
echo "✓ Found $DETAILS_COUNT FAQ items with proper accordion structure"
echo ""

# Test 5: Validate FAQ content
echo "Test 5: Validating FAQ content..."
if ! grep -q "What is this project about?" ./index.html; then
    echo "ERROR: Missing first FAQ question"
    exit 1
fi

if ! grep -q "How do I get started with this project?" ./index.html; then
    echo "ERROR: Missing second FAQ question"
    exit 1
fi

if ! grep -q "Can I contribute to this project?" ./index.html; then
    echo "ERROR: Missing third FAQ question"
    exit 1
fi
echo "✓ All FAQ questions present"
echo ""

# Test 6: Validate CSS styling
echo "Test 6: Validating CSS styling..."
if ! grep -q ".faq-section" ./styles.css; then
    echo "ERROR: Missing .faq-section CSS class"
    exit 1
fi

if ! grep -q ".faq-item" ./styles.css; then
    echo "ERROR: Missing .faq-item CSS class"
    exit 1
fi

if ! grep -q ".faq-answer" ./styles.css; then
    echo "ERROR: Missing .faq-answer CSS class"
    exit 1
fi

if ! grep -q "summary" ./styles.css; then
    echo "ERROR: Missing summary styling"
    exit 1
fi

if ! grep -q "@keyframes fadeIn" ./styles.css; then
    echo "ERROR: Missing fadeIn animation"
    exit 1
fi
echo "✓ CSS styling is complete"
echo ""

# Test 7: Validate JavaScript syntax
echo "Test 7: Validating JavaScript syntax..."
if command -v node &> /dev/null; then
    if ! node -c ./script.js 2>&1; then
        echo "ERROR: JavaScript syntax error"
        exit 1
    fi
    echo "✓ JavaScript syntax is valid"
else
    echo "⚠ Node.js not available, skipping JS syntax validation"
fi
echo ""

# Test 8: Check JavaScript functionality
echo "Test 8: Checking JavaScript functionality..."
if ! grep -q "document.addEventListener('DOMContentLoaded'" ./script.js; then
    echo "ERROR: Missing DOMContentLoaded event listener"
    exit 1
fi

if ! grep -q "querySelectorAll('.faq-item')" ./script.js; then
    echo "ERROR: Missing FAQ item selection"
    exit 1
fi

if ! grep -q "scrollIntoView" ./script.js; then
    echo "ERROR: Missing smooth scrolling functionality"
    exit 1
fi

if ! grep -q "keydown" ./script.js; then
    echo "ERROR: Missing keyboard navigation support"
    exit 1
fi
echo "✓ JavaScript functionality is implemented"
echo ""

# Test 9: Validate responsive design
echo "Test 9: Checking responsive design..."
if ! grep -q "@media (max-width: 768px)" ./styles.css; then
    echo "ERROR: Missing mobile responsive styles"
    exit 1
fi
echo "✓ Responsive design included"
echo ""

# Test 10: Validate HTML semantics
echo "Test 10: Validating semantic HTML..."
if ! grep -q "<main" ./index.html; then
    echo "ERROR: Missing main semantic element"
    exit 1
fi

if ! grep -q "<header>" ./index.html; then
    echo "ERROR: Missing header semantic element"
    exit 1
fi

if ! grep -q "<section" ./index.html; then
    echo "ERROR: Missing section semantic element"
    exit 1
fi
echo "✓ Semantic HTML structure is correct"
echo ""

echo "=================================="
echo "✓ ALL TESTS PASSED SUCCESSFULLY!"
echo "=================================="
echo ""
echo "Summary:"
echo "- HTML file structure: Valid"
echo "- FAQ accordion elements: $DETAILS_COUNT items found"
echo "- CSS styling: Complete"
echo "- JavaScript functionality: Implemented"
echo "- Responsive design: Included"
echo "- Semantic HTML: Correct"

exit 0