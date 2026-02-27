#!/bin/bash

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "Testing Contact Page (contact.html)"
echo "========================================"

# Test counter
PASSED=0
FAILED=0

# Test 1: Check if contact.html exists
echo -e "\n${YELLOW}Test 1: Check if contact.html exists${NC}"
if [ -f "./contact.html" ]; then
    echo -e "${GREEN}✓ PASSED: contact.html exists${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: contact.html does not exist${NC}"
    ((FAILED++))
    exit 1
fi

# Test 2: Check if file is valid HTML
echo -e "\n${YELLOW}Test 2: Check if file contains valid HTML structure${NC}"
if grep -q "<!DOCTYPE html>" ./contact.html && \
   grep -q "<html" ./contact.html && \
   grep -q "</html>" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Valid HTML structure found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Invalid HTML structure${NC}"
    ((FAILED++))
fi

# Test 3: Check for "Contact Us" heading
echo -e "\n${YELLOW}Test 3: Check for 'Contact Us' heading${NC}"
if grep -q "Contact Us" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: 'Contact Us' heading found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: 'Contact Us' heading not found${NC}"
    ((FAILED++))
fi

# Test 4: Check for form element
echo -e "\n${YELLOW}Test 4: Check for form element${NC}"
if grep -q "<form" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Form element found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Form element not found${NC}"
    ((FAILED++))
fi

# Test 5: Check for Name field
echo -e "\n${YELLOW}Test 5: Check for Name input field${NC}"
if grep -qi "name" ./contact.html && grep -q "<input" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Name input field found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Name input field not found${NC}"
    ((FAILED++))
fi

# Test 6: Check for Email field
echo -e "\n${YELLOW}Test 6: Check for Email input field${NC}"
if grep -qi "email" ./contact.html && grep -q "type=\"email\"" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Email input field found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Email input field not found${NC}"
    ((FAILED++))
fi

# Test 7: Check for Message field
echo -e "\n${YELLOW}Test 7: Check for Message textarea field${NC}"
if grep -qi "message" ./contact.html && grep -q "<textarea" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Message textarea field found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Message textarea field not found${NC}"
    ((FAILED++))
fi

# Test 8: Check for Submit button
echo -e "\n${YELLOW}Test 8: Check for Submit button${NC}"
if grep -q "<button" ./contact.html && grep -qi "submit" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Submit button found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Submit button not found${NC}"
    ((FAILED++))
fi

# Test 9: Check for CSS styling
echo -e "\n${YELLOW}Test 9: Check for CSS styling${NC}"
if grep -q "<style" ./contact.html || grep -q "<link.*css" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: CSS styling found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: CSS styling not found${NC}"
    ((FAILED++))
fi

# Test 10: Check for JavaScript validation code
echo -e "\n${YELLOW}Test 10: Check for JavaScript validation${NC}"
if grep -q "<script" ./contact.html && grep -qi "validate" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: JavaScript validation code found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: JavaScript validation code not found${NC}"
    ((FAILED++))
fi

# Test 11: Check for form ID
echo -e "\n${YELLOW}Test 11: Check for form ID attribute${NC}"
if grep -q 'id="contactForm"' ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Form ID attribute found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Form ID attribute not found${NC}"
    ((FAILED++))
fi

# Test 12: Check for error message elements
echo -e "\n${YELLOW}Test 12: Check for error message elements${NC}"
if grep -q "error-message" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Error message elements found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Error message elements not found${NC}"
    ((FAILED++))
fi

# Test 13: Check for success message element
echo -e "\n${YELLOW}Test 13: Check for success message element${NC}"
if grep -q "success-message" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Success message element found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Success message element not found${NC}"
    ((FAILED++))
fi

# Test 14: Validate JavaScript syntax using Node.js
echo -e "\n${YELLOW}Test 14: Validate JavaScript syntax${NC}"
if command -v node &> /dev/null; then
    # Extract JavaScript code and validate
    sed -n '/<script>/,/<\/script>/p' ./contact.html | sed '1d;$d' > /tmp/contact_script.js
    if node -c /tmp/contact_script.js 2>/dev/null; then
        echo -e "${GREEN}✓ PASSED: JavaScript syntax is valid${NC}"
        ((PASSED++))
    else
        echo -e "${RED}✗ FAILED: JavaScript syntax error${NC}"
        ((FAILED++))
    fi
    rm -f /tmp/contact_script.js
else
    echo -e "${YELLOW}⊘ SKIPPED: Node.js not available${NC}"
fi

# Test 15: Check for responsive viewport meta tag
echo -e "\n${YELLOW}Test 15: Check for responsive viewport meta tag${NC}"
if grep -q 'name="viewport"' ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Viewport meta tag found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Viewport meta tag not found${NC}"
    ((FAILED++))
fi

# Test 16: Check for email validation regex
echo -e "\n${YELLOW}Test 16: Check for email validation regex pattern${NC}"
if grep -q "emailRegex" ./contact.html || grep -qE "email.*pattern|email.*regex" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Email validation pattern found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Email validation pattern not found${NC}"
    ((FAILED++))
fi

# Test 17: Check for event listeners
echo -e "\n${YELLOW}Test 17: Check for form event listeners${NC}"
if grep -q "addEventListener" ./contact.html; then
    echo -e "${GREEN}✓ PASSED: Event listeners found${NC}"
    ((PASSED++))
else
    echo -e "${RED}✗ FAILED: Event listeners not found${NC}"
    ((FAILED++))
fi

# Print summary
echo -e "\n========================================"
echo -e "TEST SUMMARY"
echo -e "========================================"
echo -e "${GREEN}Passed: $PASSED${NC}"
echo -e "${RED}Failed: $FAILED${NC}"
echo -e "Total: $((PASSED + FAILED))"
echo -e "========================================\n"

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}All tests passed! ✓${NC}"
    exit 0
else
    echo -e "${RED}Some tests failed! ✗${NC}"
    exit 1
fi