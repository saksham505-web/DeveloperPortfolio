# Author: Saksham Khandelwal
# Reads the saved API responses and prints a short summary.
import json
from pathlib import Path

folder = Path(__file__).parent

profile = json.loads((folder / "github_profile.json").read_text(encoding="utf-8"))
posts = json.loads((folder / "sample_posts.json").read_text(encoding="utf-8"))

print("Name:", profile["name"])
print("Public repositories:", profile["public_repos"])
print("Followers:", profile["followers"])
print("Joined:", profile["created_at"])
print("Posts fetched:", len(posts))
