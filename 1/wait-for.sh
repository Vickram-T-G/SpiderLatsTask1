set -e

host="$1"
port="$2"
timeout="${3:-30}" #timeout after 30s
shift 3 || true
cmd="$@"

if [ -z "$host" ] || [ -z "$port" ]; then
    echo "Usage: $0 <host> <port> [timeout] [command]" >&2
    exit 1
fi

echo "⏳ Waiting for $host:$port (${timeout}s)..."

i=0
while [ $i -lt $timeout ]; do
    if nc -z "$host" "$port" > /dev/null 2>&1; then
        echo "✅ $host:$port is available"
        if [ -n "$cmd" ]; then
            exec $cmd
        fi
        exit 0
    fi
    
    if [ -e "/dev/tcp/$host/$port" ]; then
        echo "✅ $host:$port is available"
        if [ -n "$cmd" ]; then
            exec $cmd
        fi
        exit 0
    fi

    sleep 1
    i=$((i+1))
done

echo "❌ Timeout waiting for $host:$port"
exit 1

