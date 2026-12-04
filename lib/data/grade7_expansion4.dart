import '../models/lesson_model.dart';

const grade7Expansion4Lessons = <String, LearningLesson>{
  'Agricultural Resources': LearningLesson(
    title: 'Agricultural Resources',
    subject: 'Agriculture',
    grade: 7,
    duration: '40 minutes',
    introduction: 'Agricultural resources are the natural, human and capital resources used to produce crops and rear animals. Farmers combine these resources to produce food, raw materials and income. Understanding them helps farmers plan carefully, avoid waste and protect resources for the future.',
    objectives: [
      'Define agricultural resources and explain why they are needed.',
      'Identify natural, human and capital resources used in agriculture.',
      'Give examples of agricultural resources found or used in The Gambia.',
      'Explain how resources can be used efficiently and sustainably.',
      'Distinguish renewable resources from non-renewable resources.'
    ],
    keyTerms: [
      'Agricultural resources: the natural, human and capital inputs used in farming.',
      'Natural resources: resources supplied by nature, such as land, soil, water, sunlight and vegetation.',
      'Human resources: people and the knowledge, skills and labour they contribute.',
      'Capital resources: tools, equipment, buildings, money and other man-made assets used in production.',
      'Renewable resource: a resource that can be replenished naturally if properly managed.',
      'Non-renewable resource: a resource that is finite or takes a very long time to replace.'
    ],
    sections: [
      LessonSection(
        heading: 'Meaning and importance of agricultural resources',
        body: 'No farm can operate without resources. Farmers need land and soil for growing crops, water for plants and animals, sunlight for plant growth, labour for farm operations, and tools or money to obtain inputs. Resources help determine what a farmer can produce, how much can be produced and the cost of production. Careful planning helps prevent shortages, unnecessary expenses and waste.',
        localExample: 'A small vegetable garden needs a suitable plot, fertile soil, water, seeds, people to prepare beds and weed, and tools such as hoes and watering cans.'
      ),
      LessonSection(
        heading: 'Natural resources',
        body: 'Natural resources are obtained from the environment. Land provides space for fields, gardens, grazing and farm buildings. Soil supplies support, water, air and nutrients to plant roots. Water is needed for crops, livestock and cleaning farm equipment. Sunlight provides the energy used in photosynthesis. Climate, including rainfall, temperature and wind, influences which crops and animals can be raised. Vegetation and trees can provide shade, fodder, fruits, fuelwood and protection against wind, but they must be managed carefully. Some natural resources, such as sunlight and wind, are continuously renewed. Soil and water can be renewed or replenished, but they may be degraded or depleted through poor management.',
        localExample: 'Rainfall supports many rainy-season crops in The Gambia, while dry-season vegetable production often depends on access to wells, boreholes or other reliable water sources.'
      ),
      LessonSection(
        heading: 'Human resources',
        body: 'Human resources are the people who provide labour, knowledge, skills, experience and management. Farm workers may clear land, prepare beds, sow seeds, transplant seedlings, weed, water, feed animals, harvest and store produce. Farmers also make decisions about crop choice, timing, inputs, marketing and record keeping. Agricultural extension workers, veterinarians, mechanics and produce traders provide specialised services that support farming. Training and good health can improve the quality and safety of farm work.',
        localExample: 'A school garden may involve students, teachers and a garden supervisor. Each person can have a clear duty, such as watering, record keeping, compost preparation or tool care.'
      ),
      LessonSection(
        heading: 'Capital resources',
        body: 'Capital resources are man-made assets used to produce goods and services. They include hand tools, machinery, irrigation equipment, storage structures, fences, animal housing, transport and money used to buy farm inputs or pay for services. Capital resources can make work faster and improve production, but they must be selected according to need and maintained properly. Money is important, but it should be planned and recorded carefully.',
        localExample: 'A farmer may use a hoe, cutlass, watering can, wheelbarrow, seed store and a small irrigation pump. A farmer with limited funds may begin with essential hand tools and add equipment when it is affordable and useful.'
      ),
      LessonSection(
        heading: 'Renewable and non-renewable resources',
        body: 'Renewable resources can be replenished naturally over time when they are managed responsibly. Examples include sunlight, wind, and vegetation that is allowed to regrow. Water and soil are sometimes described as renewable, but clean water and fertile topsoil can be lost faster than nature replaces them. Non-renewable resources are limited or take extremely long periods to form. Examples include petroleum fuels and minerals. Farmers should avoid wasting fuel, protect soil, prevent water pollution and use renewable resources wisely.',
        localExample: 'Planting trees, protecting stream banks, composting suitable plant waste and preventing soil erosion help conserve resources used by farms.'
      ),
      LessonSection(
        heading: 'Efficient and sustainable use of resources',
        body: 'Efficient use means obtaining good results while avoiding unnecessary waste. Sustainable use means meeting present needs without damaging the ability of future generations to meet their needs. Farmers can conserve water by watering near plant roots and repairing leaks; maintain soil by using compost, mulch and crop rotation; protect vegetation by avoiding unnecessary tree cutting; and keep tools clean, dry and safely stored. Farm chemicals must be used only when necessary, according to label directions, and kept away from children, food and water sources. Records help farmers understand how resources are used and where savings can be made.'
      )
    ],
    activity: 'In groups, prepare a resource inventory for a small school garden. Make three headings: Natural, Human and Capital. List at least four examples under each heading. Choose two resources that could be wasted and suggest practical ways to conserve them. Present your inventory to the class.',
    homework: [
      'Define agricultural resources.',
      'Name the three main groups of agricultural resources and give four examples of each.',
      'Explain two ways natural resources support crop and animal production.',
      'Distinguish between human resources and capital resources.',
      'What is the difference between a renewable and a non-renewable resource? Give two examples of each.',
      'Suggest five ways a farmer or school garden can use agricultural resources sustainably.'
    ],
    questions: [
      QuizQuestion(
        question: 'Which of the following is a natural agricultural resource?',
        options: ['A tractor', 'Soil', 'A bank loan', 'A storage shed'],
        correctIndex: 1,
        explanation: 'Soil is a natural resource that supports plant growth and supplies water, air and nutrients to roots.'
      ),
      QuizQuestion(
        question: 'The skills, knowledge and labour provided by people are examples of:',
        options: ['Human resources', 'Capital resources', 'Mineral resources', 'Non-renewable resources'],
        correctIndex: 0,
        explanation: 'Human resources include people and the labour, skills, knowledge and management they contribute.'
      ),
      QuizQuestion(
        question: 'Which item is a capital resource?',
        options: ['Sunlight', 'Rainfall', 'A watering can', 'Natural vegetation'],
        correctIndex: 2,
        explanation: 'A watering can is a man-made tool used to support farm production, so it is a capital resource.'
      ),
      QuizQuestion(
        question: 'Which practice helps conserve water in a vegetable garden?',
        options: ['Leaving a tap running', 'Watering near plant roots', 'Removing all mulch', 'Watering paths instead of beds'],
        correctIndex: 1,
        explanation: 'Applying water near plant roots reduces unnecessary loss and directs water where plants need it.'
      ),
      QuizQuestion(
        question: 'Which statement about soil and water is most accurate?',
        options: ['They can never be damaged', 'They are unlimited everywhere', 'They need careful management even though natural processes can renew them', 'They are both man-made resources'],
        correctIndex: 2,
        explanation: 'Soil and water can be replenished, but erosion, pollution and overuse can damage or deplete them faster than they recover.'
      ),
      QuizQuestion(
        question: 'Petroleum fuel is generally classified as:',
        options: ['A non-renewable resource', 'A human resource', 'A crop resource', 'A renewable resource'],
        correctIndex: 0,
        explanation: 'Petroleum takes millions of years to form and is available in limited quantities, so it is non-renewable.'
      )
    ],
  ),
};
