import re

STOP_WORDS = {
    "the", "is", "a", "an", "to", "of", "and", "in",
    "on", "for", "with", "at", "by", "from", "this",
    "that", "it", "be", "as", "are", "was"
}


def extract_keywords(text: str):
    words = re.findall(r"\b[a-zA-Z]{3,}\b", text.lower())

    keywords = []

    for word in words:
        if word not in STOP_WORDS and word not in keywords:
            keywords.append(word)

    return keywords[:5]