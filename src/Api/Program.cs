var builder = WebApplication.CreateBuilder(args);
builder.Services.AddHealthChecks();

var app = builder.Build();

app.MapGet("/", () => "API is running inside Docker!");
app.MapGet("/hello", () => new { message = "Hello from Dockerized .NET API!" });

// Used by the Kubernetes probes.
app.MapHealthChecks("/health");

app.Run();
