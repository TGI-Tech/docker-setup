
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => "API is running inside Docker!");
app.MapGet("/hello", () => new { message = "Hello from Dockerized .NET API!" });

app.Run();
