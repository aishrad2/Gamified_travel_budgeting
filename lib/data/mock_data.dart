import '../models/quiz_question.dart';
import '../models/fact.dart';

final List<QuizQuestion> hkQuizzes = [
  QuizQuestion(
    id: 'q1',
    question: 'You’re at a 7-Eleven. A bottle of Lemon Tea costs \$12 HKD. Using the "Divide by 8" shortcut, about how much is this in USD?',
    options: ['\$1.00', '\$1.50', '\$2.50'],
    answerIndex: 1,
    proTip: 'A quick way to estimate HKD to USD is to divide by 8 (or 7.8 for precision).',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'A McDonald’s Value Meal in HK costs roughly \$45 HKD. If you have \$100 USD in your pocket, roughly how many of these meals can you buy?',
    options: ['~8 meals', '~12 meals', '~17 meals'],
    answerIndex: 2,
    proTip: 'Food in HK can be very affordable if you eat local!',
  ),
  QuizQuestion(
    id: 'q3',
    question: 'You see a cool shirt for \$199 HKD. Rounding to the nearest "friendly" number, what is the fastest way to estimate the USD cost?',
    options: ['\$199 / 10', '\$200 / 8', '\$150 / 5'],
    answerIndex: 1,
    proTip: 'Always round up to the nearest 10s or 100s before dividing. It keeps your brain from melting at the checkout counter.',
  ),
  QuizQuestion(
    id: 'q4',
    question: 'An ATM asks: "Would you like to be charged in your Home Currency (USD) or Local Currency (HKD)?" Which do you choose to save 3-5% in hidden fees?',
    options: ['Home Currency (USD)', 'Local Currency (HKD)', 'It doesn\'t matter'],
    answerIndex: 1,
    proTip: 'Never let the ATM do the conversion (Dynamic Currency Conversion). Always choose HKD and let your bank handle the rate.',
  ),
  QuizQuestion(
    id: 'q5',
    question: 'What is the "refundable deposit" you pay when you first buy a physical On-Loan Octopus card?',
    options: ['\$20 HKD', '\$50 HKD', '\$100 HKD'],
    answerIndex: 1,
    proTip: 'This \$50 is a deposit. You get it back at the airport when you leave HK, minus a small handling fee!',
  ),
  QuizQuestion(
    id: 'q6',
    question: 'A taxi from the airport to Central is \$350 HKD. The Airport Express train is \$110 HKD. How much do you save in USD by taking the train?',
    options: ['~\$15 USD', '~\$30 USD', '~\$45 USD'],
    answerIndex: 1,
    proTip: 'Public transport in HK is a student’s best friend.',
  ),
  QuizQuestion(
    id: 'q7',
    question: 'As an exchange student, you are eligible for the "Personalized Student Octopus." How much of a discount do you get on MTR (Subway) fares?',
    options: ['10%', '25%', 'Roughly 50%'],
    answerIndex: 2,
    proTip: 'Apply for this as soon as you get your Student ID. It’s the single biggest money-saver for students in HK.',
  ),
  QuizQuestion(
    id: 'q8',
    question: 'In Hong Kong, do you usually need to leave a 15-20% tip like in the US?',
    options: ['Yes, always.', 'No, but you can leave small change.', 'Only if the service was amazing.'],
    answerIndex: 1,
    proTip: 'Most local spots don\'t expect tips. This saves you roughly \$10 HKD per meal—that’s a free drink every 5 meals!',
  ),
  QuizQuestion(
    id: 'q9',
    question: 'Which bank\'s ATMs in HK are famous for often having zero local transaction fees for international cards?',
    options: ['Standalone machines', 'Hang Seng Bank or HSBC', 'Airport exchange kiosks'],
    answerIndex: 1,
    proTip: 'Look for the red or green logos. Avoid standalone "generic" ATMs in tourist areas.',
  ),
  QuizQuestion(
    id: 'q10',
    question: 'Your Octopus card balance is \$2 HKD. Your bus fare is \$6 HKD. Can you still board the bus?',
    options: ['Yes, it allows one negative transaction.', 'No, you’ll be kicked off.', 'Only if you have a credit card.'],
    answerIndex: 0,
    proTip: 'An Octopus card allows you to go negative once (up to -\$35 or -\$50 HKD).',
  ),
];

final List<Fact> hkFacts = [
  Fact(
    id: 'f1',
    title: 'The Octopus Card',
    content: 'It\'s not just for transport! You can use it at 7-Eleven, supermarkets, and even some vending machines.',
    category: 'Transport',
  ),
  Fact(
    id: 'f2',
    title: 'Water is not free',
    content: 'Unlike the US, restaurants usually don\'t serve free ice water. You might get hot tea, or you have to buy bottled water.',
    category: 'Dining',
  ),
];
