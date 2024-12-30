#!/bin/bash
# Build script for Unix-like systems
# Because even Linux users deserve to rescue princesses

echo ""
echo "========================================"
echo "  BUILDING RESCUE PRINCESS IN PHP"
echo "========================================"
echo ""

# PHP is the only runtime requirement
if ! command -v php &> /dev/null; then
    echo "[ERROR] PHP is not installed!"
    echo "Please install PHP from https://www.php.net/"
    echo ""
    exit 1
fi

if command -v composer &> /dev/null; then
    echo "Generating optimized Composer autoloader..."
    composer install --no-interaction --optimize-autoloader || exit 1
else
    echo "Composer is not installed; using the built-in autoloader."
fi

echo ""
echo "Build complete!"
echo ""
echo "========================================"
echo "  BUILD SUCCESSFUL!"
echo "========================================"
echo ""
echo "You can now run the game with: ./run.sh"
echo "Or: php game.php"
echo ""
