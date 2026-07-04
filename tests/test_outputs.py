import json
import re
from collections import Counter
from pathlib import Path


def expected_results():
    paths = Counter()
    ips = set()
    total = 0

    with open("/app/access.log", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            total += 1
            ips.add(line.split()[0])
            m = re.search(r'"(?:GET|POST|PUT|DELETE|HEAD|PATCH) (\S+) ', line)
            if m:
                paths[m.group(1)] += 1

    return {
        "total_requests": total,
        "unique_ips": len(ips),
        "top_path": paths.most_common(1)[0][0],
    }


def test_report_values():
    expected = expected_results()

    with open("/app/report.json", encoding="utf-8") as f:
        actual = json.load(f)

    assert actual == expected