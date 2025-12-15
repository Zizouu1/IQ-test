import '../models/question.dart';

List<Question> questions = [
  Question(
    id: 1,
    text: "Which number comes next in the series? 2, 4, 8, 16, ...",
    options: ["24", "32", "64", "20"],
    correctOptionIndex: 1,
  ),
  Question(
    id: 2,
    text: "Leaf is to Tree as Page is to...",
    options: ["Forest", "Root", "Book", "Paper"],
    correctOptionIndex: 2,
  ),
  Question(
    id: 3,
    text: "Select the odd one out.",
    options: ["Apple", "Orange", "Banana", "Carrot"],
    correctOptionIndex: 3,
  ),
  Question(
    id: 4,
    text:
        "If some Smaugs are Thors and some Thors are Thrains, then some Smaugs are definitely Thrains.",
    options: ["True", "False", "Cannot be determined"],
    correctOptionIndex: 2,
  ),
  Question(
    id: 5,
    text: "What number is one half of one quarter of one tenth of 800?",
    options: ["2", "5", "8", "10"],
    correctOptionIndex: 3, // (800 / 10) / 4 / 2 = 80 / 4 / 2 = 20 / 2 = 10
  ),
  Question(
    id: 6,
    text: "Finger is to Hand as Toe is to...",
    options: ["Leg", "Foot", "Ankle", "Knee"],
    correctOptionIndex: 1,
  ),
  Question(
    id: 7,
    text: "Which word is the synonym of 'Benevolent'?",
    options: ["Cruel", "Kind", "Angry", "Passive"],
    correctOptionIndex: 1,
  ),
  Question(
    id: 8,
    text: "6, 11, 21, 36, 56, ...?",
    options: ["76", "81", "91", "86"],
    correctOptionIndex: 1, // +5, +10, +15, +20, +25 -> 56+25=81
  ),
  Question(
    id: 9,
    text:
        r"A bat and a ball cost $1.10 in total. The bat costs $1.00 more than the ball. How much does the ball cost?",
    options: [r"$0.10", r"$0.05", r"$0.15", r"$0.01"],
    correctOptionIndex: 1, // x + (x+1) = 1.1 -> 2x = 0.1 -> x = 0.05
  ),
  Question(
    id: 10,
    text: "Create a rearrangement of the letters: 'EARTH'",
    options: ["HEART", "TEARH", "HATER", "RATEH"],
    correctOptionIndex: 0,
  ),
];
