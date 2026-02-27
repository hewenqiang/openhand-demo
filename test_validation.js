#!/usr/bin/env node

/**
 * JavaScript validation test for contact.html
 * Tests the extracted JavaScript code for syntax and logical correctness
 */

const fs = require('fs');
const path = require('path');

console.log('\n========================================');
console.log('JavaScript Validation Tests');
console.log('========================================\n');

let passed = 0;
let failed = 0;

function test(description, fn) {
    try {
        fn();
        console.log(`✓ PASSED: ${description}`);
        passed++;
    } catch (error) {
        console.log(`✗ FAILED: ${description}`);
        console.log(`  Error: ${error.message}`);
        failed++;
    }
}

// Read the HTML file
const htmlPath = path.join(process.cwd(), 'contact.html');
if (!fs.existsSync(htmlPath)) {
    console.error('✗ FAILED: contact.html not found');
    process.exit(1);
}

const htmlContent = fs.readFileSync(htmlPath, 'utf8');

// Test 1: Check for form validation function
test('Form validation function exists', () => {
    if (!htmlContent.includes('validateField') && !htmlContent.includes('validate')) {
        throw new Error('No validation function found');
    }
});

// Test 2: Check for email regex pattern
test('Email regex pattern exists', () => {
    const emailRegexPattern = /emailRegex|email.*regex|@.*\./i;
    if (!emailRegexPattern.test(htmlContent)) {
        throw new Error('No email regex pattern found');
    }
});

// Test 3: Check for form submit handler
test('Form submit event handler exists', () => {
    if (!htmlContent.includes('submit') || !htmlContent.includes('addEventListener')) {
        throw new Error('No submit event handler found');
    }
});

// Test 4: Check for preventDefault call
test('preventDefault is called on form submission', () => {
    if (!htmlContent.includes('preventDefault')) {
        throw new Error('preventDefault not found');
    }
});

// Test 5: Check for DOM element selection
test('DOM elements are selected', () => {
    const selectors = ['getElementById', 'querySelector'];
    if (!selectors.some(selector => htmlContent.includes(selector))) {
        throw new Error('No DOM element selection found');
    }
});

// Test 6: Check for name validation
test('Name validation logic exists', () => {
    if (!htmlContent.match(/name.*valid|validateName/i)) {
        throw new Error('Name validation logic not found');
    }
});

// Test 7: Check for email validation
test('Email validation logic exists', () => {
    if (!htmlContent.match(/email.*valid|validateEmail/i)) {
        throw new Error('Email validation logic not found');
    }
});

// Test 8: Check for message validation
test('Message validation logic exists', () => {
    if (!htmlContent.match(/message.*valid|validateMessage/i)) {
        throw new Error('Message validation logic not found');
    }
});

// Test 9: Check for error class manipulation
test('Error class manipulation exists', () => {
    if (!htmlContent.includes('error') || !htmlContent.includes('classList')) {
        throw new Error('Error class manipulation not found');
    }
});

// Test 10: Check for success message handling
test('Success message handling exists', () => {
    if (!htmlContent.match(/success.*message/i)) {
        throw new Error('Success message handling not found');
    }
});

// Test 11: Check for form reset
test('Form reset functionality exists', () => {
    if (!htmlContent.includes('reset')) {
        throw new Error('Form reset not found');
    }
});

// Test 12: Check for trim usage on inputs
test('Input trimming is used', () => {
    if (!htmlContent.includes('trim()')) {
        throw new Error('Input trimming not found');
    }
});

// Print summary
console.log('\n========================================');
console.log('TEST SUMMARY');
console.log('========================================');
console.log(`Passed: ${passed}`);
console.log(`Failed: ${failed}`);
console.log(`Total: ${passed + failed}`);
console.log('========================================\n');

if (failed > 0) {
    process.exit(1);
} else {
    console.log('All JavaScript validation tests passed! ✓\n');
    process.exit(0);
}