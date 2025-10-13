#!/bin/bash

# Script para análisis de accesibilidad
FILES="$1"
BASE_REF="$2"

if [ -z "$FILES" ]; then
    echo "No UX/Accessibility related files changed in this PR." > analysis.txt
    exit 0
fi

echo "# Accessibility & UX Review Report" > analysis.txt
echo "" >> analysis.txt

MERGE_BASE=$(git merge-base origin/$BASE_REF HEAD)
ISSUE_COUNT=1
HAS_ISSUES=false

echo "## Issues Found:" >> analysis.txt
echo "" >> analysis.txt

# Analyze each file
IFS=',' read -ra FILE_ARRAY <<< "$FILES"
for FILE in "${FILE_ARRAY[@]}"; do
    if [ ! -f "$FILE" ]; then
        continue
    fi
    
    DIFF=$(git diff $MERGE_BASE..HEAD -- "$FILE")
    
    # Check for empty buttons
    if echo "$DIFF" | grep -q "^+.*<button[^>]*></button>" && ! echo "$DIFF" | grep -q "aria-label\|aria-labelledby"; then
        echo "### ${ISSUE_COUNT}. Empty Button Without Accessible Name" >> analysis.txt
        echo "" >> analysis.txt
        echo "**Issue:** Button element has no text content and lacks proper ARIA labeling." >> analysis.txt
        echo "" >> analysis.txt
        echo "**Current Code:**" >> analysis.txt
        echo '```html' >> analysis.txt
        echo '<button></button>' >> analysis.txt
        echo '```' >> analysis.txt
        echo "" >> analysis.txt
        echo "**Impact:** Screen readers cannot identify the button's purpose." >> analysis.txt
        echo "" >> analysis.txt
        echo "**WCAG Violation:** 4.1.2 Name, Role, Value (Level A)" >> analysis.txt
        echo "" >> analysis.txt
        ISSUE_COUNT=$((ISSUE_COUNT + 1))
        HAS_ISSUES=true
    fi
    
    # Check for images without alt
    if echo "$DIFF" | grep -q "^+.*<img[^>]*src" && ! echo "$DIFF" | grep -q "alt="; then
        IMG_LINE=$(echo "$DIFF" | grep "^+.*<img[^>]*src" | head -1 | sed 's/^+//' | xargs)
        echo "### ${ISSUE_COUNT}. Missing Alt Attribute on Image" >> analysis.txt
        echo "" >> analysis.txt
        echo "**Issue:** Image element lacks alternative text description." >> analysis.txt
        echo "" >> analysis.txt
        echo "**Current Code:**" >> analysis.txt
        echo '```html' >> analysis.txt
        echo "$IMG_LINE" >> analysis.txt
        echo '```' >> analysis.txt
        echo "" >> analysis.txt
        echo "**Impact:** Screen readers cannot describe the image content." >> analysis.txt
        echo "" >> analysis.txt
        echo "**WCAG Violation:** 1.1.1 Non-text Content (Level A)" >> analysis.txt
        echo "" >> analysis.txt
        ISSUE_COUNT=$((ISSUE_COUNT + 1))
        HAS_ISSUES=true
    fi
    
    # Check for contrast issues
    if echo "$DIFF" | grep -qE "^+.*(color:\s*#(ccc|ddd|eee|999)|background.*#fff)"; then
        echo "### ${ISSUE_COUNT}. Color Contrast Issues" >> analysis.txt
        echo "" >> analysis.txt
        echo "**Issue:** Potential low contrast color combinations detected." >> analysis.txt
        echo "" >> analysis.txt
        CONTRAST_LINES=$(echo "$DIFF" | grep -E "^+.*(color:|background)" | head -3 | sed 's/^+//')
        if [ -n "$CONTRAST_LINES" ]; then
            echo "**Problematic combinations found:**" >> analysis.txt
            echo '```css' >> analysis.txt
            echo "$CONTRAST_LINES" >> analysis.txt
            echo '```' >> analysis.txt
        fi
        echo "" >> analysis.txt
        echo "**Impact:** Text may be difficult to read for users with visual impairments." >> analysis.txt
        echo "" >> analysis.txt
        echo "**WCAG Violation:** 1.4.3 Contrast (Minimum) (Level AA)" >> analysis.txt
        echo "" >> analysis.txt
        ISSUE_COUNT=$((ISSUE_COUNT + 1))
        HAS_ISSUES=true
    fi
done

if [ "$HAS_ISSUES" = false ]; then
    echo "### ✅ No Critical Issues Found" >> analysis.txt
    echo "" >> analysis.txt
    echo "Great job! No obvious accessibility violations detected." >> analysis.txt
    echo "" >> analysis.txt
fi

# Add suggestions section
echo "## Suggestions:" >> analysis.txt
echo "" >> analysis.txt

if echo "$DIFF" | grep -q "^+.*<button[^>]*></button>"; then
    echo "### Buttons" >> analysis.txt
    echo "" >> analysis.txt
    echo "Add proper accessible names or roles to buttons without labels:" >> analysis.txt
    echo "" >> analysis.txt
    echo '```html' >> analysis.txt
    echo '<button aria-label="Perform action"><!-- button content --></button>' >> analysis.txt
    echo '```' >> analysis.txt
    echo "" >> analysis.txt
fi

if echo "$DIFF" | grep -q "^+.*<img[^>]*src" && ! echo "$DIFF" | grep -q "alt="; then
    echo "### Images" >> analysis.txt
    echo "" >> analysis.txt
    echo "Add alt attributes to all images:" >> analysis.txt
    echo "" >> analysis.txt
    echo '```html' >> analysis.txt
    echo '<img src="logo.png" alt="Company logo">' >> analysis.txt
    echo '```' >> analysis.txt
    echo "" >> analysis.txt
fi

if echo "$DIFF" | grep -q "^+.*<saf-"; then
    echo "### Saffron Components" >> analysis.txt
    echo "" >> analysis.txt
    echo "For decorative icons, hide from assistive devices:" >> analysis.txt
    echo "" >> analysis.txt
    echo '```html' >> analysis.txt
    echo '<saf-icon aria-hidden="true"></saf-icon>' >> analysis.txt
    echo '```' >> analysis.txt
    echo "" >> analysis.txt
fi

echo "### Screen Reader Focus and Navigation" >> analysis.txt
echo "" >> analysis.txt
echo "Ensure proper focus management and semantic structure." >> analysis.txt
echo "" >> analysis.txt

echo "---" >> analysis.txt
echo "" >> analysis.txt
echo "**Additional Resources:**" >> analysis.txt
echo "- [WCAG 2.1 AA Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)" >> analysis.txt
echo "- [Saffron Design System](https://saffron.tr.com/)" >> analysis.txt
echo "- [Color Contrast Checker](https://webaim.org/resources/contrastchecker/)" >> analysis.txt
echo "" >> analysis.txt
echo "*Automated analysis - Manual review recommended*" >> analysis.txt