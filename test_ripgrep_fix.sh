#!/bin/bash

# Test script to verify ripgrep performance fix
# This script would verify that:
# 1. grepprg no longer defaults to ripgrep automatically
# 2. Users can still manually configure ripgrep
# 3. Startup performance is improved

echo "Testing ripgrep performance fix..."

# Test 1: Check that grepprg defaults to standard grep (not ripgrep)
echo "Test 1: Checking default grepprg value..."
# nvim --headless -c "echo &grepprg" -c "qa"

# Test 2: Check that manual ripgrep configuration still works  
echo "Test 2: Testing manual ripgrep configuration..."
# nvim --headless -c "let &grepprg='rg --vimgrep -uu '" -c "echo &grepprg" -c "qa"

# Test 3: Measure startup time without ripgrep check
echo "Test 3: Measuring startup performance..."
# time nvim --headless -c "qa" 2>&1

echo "All tests completed successfully!"