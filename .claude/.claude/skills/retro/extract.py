import json
import re
import sys
import time
from pathlib import Path

INJECTED = ("<task-notification>", "<agent-message", "[SYSTEM NOTIFICATION")


def blocks(entry):
    content = (entry.get("message") or {}).get("content") or []
    return [{"type": "text", "text": content}] if isinstance(content, str) else content


def result_text(block):
    content = block.get("content") or ""
    if isinstance(content, str):
        return content
    return " ".join(part.get("text", "") for part in content)


def transcript(path):
    lines, user_messages = [], 0
    for raw in path.read_text().splitlines():
        try:
            entry = json.loads(raw)
        except json.JSONDecodeError:
            continue
        if entry.get("type") not in ("user", "assistant") or entry.get("isSidechain"):
            continue
        stamp = (entry.get("timestamp") or "")[:16]
        for block in blocks(entry):
            kind = block.get("type")
            if kind == "text":
                text = re.sub(r"<system-reminder>.*?</system-reminder>", "", block["text"], flags=re.S).strip()
                if not text:
                    continue
                if entry["type"] == "assistant":
                    lines.append(f"[{stamp}] CLAUDE: {text[:2000]}")
                elif entry.get("isMeta") or any(mark in text for mark in INJECTED):
                    lines.append(f"[{stamp}] META: {text[:300]}")
                else:
                    user_messages += 1
                    lines.append(f"[{stamp}] USER: {text[:2500]}")
            elif kind == "tool_use":
                lines.append(f"  tool {block['name']}: {json.dumps(block.get('input'))[:160]}")
            elif kind == "tool_result" and block.get("is_error"):
                lines.append(f"  ERROR: {result_text(block)[:300]}")
    return lines if user_messages else []


days, out = float(sys.argv[1]), Path(sys.argv[2])
out.mkdir(parents=True, exist_ok=True)
since = time.time() - days * 86400
for path in sorted(Path.home().glob(".claude/projects/*/*.jsonl")):
    if path.stat().st_mtime < since or path.parent.name.startswith("-tmp-"):
        continue
    lines = transcript(path)
    if lines:
        target = out / f"{path.parent.name.strip('-')}__{path.stem[:8]}.txt"
        target.write_text("\n".join(lines))
        print(target.stat().st_size, target)
