import '../models/lesson_model.dart';

const grade7Expansion2Lessons = <String, LearningLesson>{
  'Mixtures and Separation': LearningLesson(
    title: 'Mixtures and Separation', subject: 'Science', grade: 7, duration: '35 minutes',
    introduction: 'A mixture is made when two or more substances are combined without forming a new substance. Many mixtures can be separated by physical methods because their substances keep their own properties.',
    objectives: [
      'Define a mixture and distinguish it from a pure substance.',
      'Identify common mixtures found at home and school.',
      'Describe simple methods used to separate mixtures.',
      'Choose a suitable separation method for a given mixture.'
    ],
    keyTerms: [
      'Mixture: two or more substances physically combined.',
      'Solution: a mixture in which a solute dissolves in a solvent.',
      'Solute: the substance that dissolves.',
      'Solvent: the substance that dissolves another substance.',
      'Filtration: separating an insoluble solid from a liquid using a filter.',
      'Evaporation: changing a liquid into vapour, leaving dissolved material behind.'
    ],
    sections: [
      LessonSection(heading: 'What is a mixture?', body: 'A mixture contains two or more substances that are physically combined. The substances are not chemically joined and can often be separated by physical methods. Mixtures may be solid-solid, solid-liquid, liquid-liquid or gas mixtures.', localExample: 'Clean sand mixed with small stones, rice mixed with grains of dirt, and salt dissolved in water are examples of mixtures. Air is also a mixture of gases.'),
      LessonSection(heading: 'Solutions and suspensions', body: 'When a substance dissolves evenly in a liquid, it forms a solution. Salt dissolved in clean water is an example. The dissolved salt is the solute and the water is the solvent. In a suspension, particles do not dissolve and may settle when left undisturbed. Muddy water is a suspension.'),
      LessonSection(heading: 'Methods of separation', body: 'Hand-picking removes larger unwanted materials by hand. Sieving separates particles of different sizes. Filtration separates an insoluble solid from a liquid. Sedimentation allows heavier particles to settle, and decantation carefully pours off the clearer liquid. Evaporation can recover a dissolved solid such as salt from a salt solution. Magnetic separation can remove magnetic materials from a mixture when suitable.', localExample: 'A household sieve can separate stones or large pieces from grain. A clean filter cloth can remove many suspended particles from water, but filtering alone does not make unsafe water safe to drink.'),
      LessonSection(heading: 'Choosing a safe method', body: 'The method depends on the properties of the materials. Use sieving when particle sizes differ, filtration when an insoluble solid is mixed with a liquid, and evaporation when a dissolved solid must be recovered. Do not taste substances in science activities. Any water intended for drinking must be treated using a reliable method recommended by health authorities.')
    ],
    activity: 'With teacher supervision, separate a dry mixture of clean sand and small stones using a sieve. Then observe muddy water settling in a clear container. Record which method works for each mixture. Do not drink the water or use unknown substances.',
    homework: [
      'Define a mixture and give three examples.',
      'Explain the difference between a solution and a suspension.',
      'Name a suitable method for separating sand from water.',
      'How could salt be recovered from a salt solution?',
      'Why is filtering muddy water not always enough to make it safe to drink?'
    ],
    questions: [
      QuizQuestion(question: 'A mixture is made when:', options: ['Two or more substances are physically combined', 'All substances disappear', 'A new element is always formed', 'A substance changes into light'], correctIndex: 0, explanation: 'A mixture contains substances physically combined without necessarily forming a new substance.'),
      QuizQuestion(question: 'Which method separates an insoluble solid from a liquid?', options: ['Filtration', 'Melting', 'Freezing only', 'Magnetising water'], correctIndex: 0, explanation: 'Filtration uses a filter to retain insoluble solid particles while liquid passes through.'),
      QuizQuestion(question: 'Salt dissolved in water forms a:', options: ['Solution', 'Pure element', 'Gas', 'Metal'], correctIndex: 0, explanation: 'Salt dissolves in water to form a solution.'),
      QuizQuestion(question: 'Which method is suitable for separating grains of different sizes?', options: ['Sieving', 'Condensation', 'Respiration', 'Photosynthesis'], correctIndex: 0, explanation: 'A sieve separates particles according to size.')
    ],
  ),
  'Crop Groups and Life Cycles': LearningLesson(
    title: 'Crop Groups and Life Cycles', subject: 'Agriculture', grade: 7, duration: '40 minutes',
    introduction: 'Crops are plants grown and managed by people for food, income, animal feed, fibre, oil and other uses. Farmers classify crops in different ways, including by their main use and by the length of time they take to complete their life cycle.',
    objectives: [
      'Define a crop and identify common crops grown in The Gambia.',
      'Group crops according to their main uses.',
      'Classify crops as annual, biennial or perennial.',
      'Explain why crop classification is useful to farmers.'
    ],
    keyTerms: [
      'Crop: a plant grown and managed for a useful purpose.',
      'Cereal: a grass grown mainly for its edible grain.',
      'Legume: a plant group that includes many crops whose seeds grow in pods.',
      'Annual: a plant that completes its life cycle within one growing season or year.',
      'Biennial: a plant that normally completes its life cycle over two growing seasons.',
      'Perennial: a plant that lives for more than two years.'
    ],
    sections: [
      LessonSection(heading: 'Common crop groups by use', body: 'Food crops are grown for human consumption. Cereal crops include rice, maize, millet and sorghum. Root and tuber crops include cassava and sweet potato. Legumes include groundnut, cowpea and beans. Oil crops are grown for oil, including groundnut and sesame. Fibre crops provide fibres, while forage crops are grown for feeding livestock. Some crops can belong to more than one use group.', localExample: 'In The Gambia, rice, millet, maize, groundnut, cowpea, cassava and vegetables are important examples. Groundnut is both a food legume and an oil crop.'),
      LessonSection(heading: 'Annual crops', body: 'Annual crops complete their life cycle—from germination through growth and reproduction to seed production—within one growing season or year. Many field crops grown during the rainy season are annuals. Examples include maize, rice, millet, sorghum and groundnut.' , localExample: 'A farmer may plant maize at the start of the rainy season, harvest the mature cobs and obtain seed for the next planting season.'),
      LessonSection(heading: 'Biennial crops', body: 'Biennial plants normally complete their life cycle over two growing seasons. During the first season they mainly grow leaves, stems and roots, storing food. During the second season they flower, produce seeds and then die. Some vegetables, such as carrot and onion, are biennial in their natural life cycle, although they are often harvested before flowering.'),
      LessonSection(heading: 'Perennial crops', body: 'Perennial crops live for more than two years and may produce for several seasons. Examples include mango, citrus, coconut and oil palm. Some perennial crops provide fruit or other products year after year when properly managed. Farmers consider the long-term space, water, care and harvesting needs of these crops.'),
      LessonSection(heading: 'Why classification matters', body: 'Knowing a crop’s use and life cycle helps farmers plan planting dates, land use, rotations, harvesting, storage and marketing. It also helps distinguish a crop’s use group from its life-cycle group. A crop may belong to more than one use group but has its own life-cycle classification.')
    ],
    activity: 'Make a table of six crops grown or sold in your community. For each crop, record its main use group and whether it is annual, biennial or perennial. Ask a knowledgeable farmer or teacher if you are unsure. Do not confuse the crop’s use group with its life cycle.',
    homework: [
      'Define crop and name five crops commonly grown in The Gambia.',
      'Give two examples each of cereal crops, legumes and root or tuber crops.',
      'Define annual, biennial and perennial crops.',
      'Classify maize, mango and carrot by life cycle.',
      'Explain why farmers need to know the life cycle of a crop.'
    ],
    questions: [
      QuizQuestion(question: 'Which of the following is a cereal crop?', options: ['Maize', 'Groundnut', 'Cassava', 'Mango'], correctIndex: 0, explanation: 'Maize is a cereal grass grown for its grain.'),
      QuizQuestion(question: 'A plant that completes its life cycle within one growing season is called:', options: ['Annual', 'Biennial', 'Perennial', 'Evergreen only'], correctIndex: 0, explanation: 'Annual plants complete their life cycle within one growing season or year.'),
      QuizQuestion(question: 'Which crop is commonly classified as perennial?', options: ['Mango', 'Maize', 'Rice', 'Groundnut'], correctIndex: 0, explanation: 'Mango trees live for many years and can produce fruit over several seasons.'),
      QuizQuestion(question: 'Groundnut is important because it can be grouped as:', options: ['A legume and an oil crop', 'A cereal only', 'A root crop only', 'A fibre crop only'], correctIndex: 0, explanation: 'Groundnut is a legume and is also grown for its oil.')
    ],
  ),
};
