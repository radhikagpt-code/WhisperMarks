def predict_category(text: str):

    text = text.lower()

    categories = {
        "Education": [
            "study", "assignment", "college",
            "exam", "dbms", "python",
            "project", "lecture"
        ],

        "Work": [
            "meeting", "office", "client",
            "email", "deadline"
        ],

        "Shopping": [
            "buy", "grocery", "shopping",
            "amazon", "flipkart"
        ],

        "Health": [
            "gym", "doctor", "medicine",
            "workout", "exercise"
        ],

        "Personal": [
            "mom", "dad", "birthday",
            "friend", "family"
        ]
    }

    for category, words in categories.items():
        for word in words:
            if word in text:
                return category

    return "General"