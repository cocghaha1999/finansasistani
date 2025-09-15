# Simple PowerShell HTTP Server
$port = 8080
$directory = Get-Location

Write-Host "Starting HTTP server on port $port..."
Write-Host "Directory: $directory"
Write-Host "Open in browser: http://localhost:$port"
Write-Host "Press Ctrl+C to stop"

# Try different server methods
try {
    # Method 1: Try with Python if available
    python -m http.server $port
} catch {
    try {
        # Method 2: Try with Node.js if available
        npx http-server -p $port -c-1
    } catch {
        # Method 3: Use PowerShell HTTP listener
        Write-Host "Using PowerShell HTTP listener..."
        
        $listener = New-Object System.Net.HttpListener
        $listener.Prefixes.Add("http://localhost:$port/")
        $listener.Start()
        
        Write-Host "Server started at http://localhost:$port/"
        
        while ($listener.IsListening) {
            $context = $listener.GetContext()
            $request = $context.Request
            $response = $context.Response
            
            $path = $request.Url.LocalPath
            if ($path -eq "/") { $path = "/index.html" }
            
            $filePath = Join-Path $directory $path.TrimStart('/')
            
            if (Test-Path $filePath) {
                $content = Get-Content $filePath -Raw -Encoding UTF8
                $response.ContentType = switch -Regex ($filePath) {
                    "\.html?$" { "text/html; charset=utf-8" }
                    "\.css$" { "text/css" }
                    "\.js$" { "application/javascript" }
                    default { "text/plain" }
                }
                $buffer = [System.Text.Encoding]::UTF8.GetBytes($content)
                $response.ContentLength64 = $buffer.Length
                $response.OutputStream.Write($buffer, 0, $buffer.Length)
            } else {
                $response.StatusCode = 404
                $error = "File not found: $path"
                $buffer = [System.Text.Encoding]::UTF8.GetBytes($error)
                $response.ContentLength64 = $buffer.Length
                $response.OutputStream.Write($buffer, 0, $buffer.Length)
            }
            
            $response.Close()
        }
    }
}
