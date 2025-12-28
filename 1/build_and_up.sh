set -e  #leave on err

echo "--------------------------------------"
echo "Starting..."
echo "--------------------------------------"

#if .env DONE:
if [ ! -f .env ]; then
    if [ -f env.example ]; then
    echo "Critical😵‍💫: .env not found. Copying from env.example..."
        cp env.example .env
    else
        echo "Error☠️💀:Both .env and env.example is NOT FOUND!"
        exit 1
    fi
fi

#if docker is NOT running:
if ! docker info > /dev/null 2>&1; then
    echo "Error☠️💀:docker is NOT running"
    exit 1
fi

echo "🔨 Building imgs..."
docker compose build --pull

echo "🚀 Starting services..."
docker compose up -d

echo "please waitt.."
sleep 5

echo "--- ✅ Deployment Status ---"
docker compose ps



