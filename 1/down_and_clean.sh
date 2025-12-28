set -e

echo "Stopping.."
docker compose down -v

# Ask if user wants to remove images as well
echo ""
read -p "🗑️do you want to remove built imgs as well? (y/N): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗑️removing imgs..."
    docker compose down --rmi all -v --remove-orphans
    echo "imgs removed"
fi

# Optional: Clean up dangling resources
echo ""
read -p "🧹 do you want to run system prune -- ⚠️this will remove ALL unused docker data from PC? (y/N): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker system prune -f
    echo "system cleaned"
fi

echo "✅cleanup DONE!"


