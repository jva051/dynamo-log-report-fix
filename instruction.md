Your task is to analyze the provided `access.log` file and produce a JSON report named `report.json` in the `/app` directory.

The report must contain the following fields:

- `total_requests`: the total number of requests in the log.
- `unique_ips`: the number of unique client IP addresses.
- `top_path`: the request path that appears most frequently.

The output must be valid JSON.

Success criteria:

1. Read the input from `/app/access.log`.
2. Generate `/app/report.json`.
3. The JSON contains the required fields with correct values.
4. The report is valid JSON and can be parsed without errors.