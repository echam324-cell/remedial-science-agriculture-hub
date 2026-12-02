import '../models/lesson_model.dart';

// Additional Grade 7 foundation lessons. These introduce core strands that
// complement the existing biology and soil/agriculture lessons.
const grade7ExpansionLessons = <String, LearningLesson>{
  'States of Matter': LearningLesson(
    title: 'States of Matter', subject: 'Science', grade: 7, duration: '35 minutes',
    introduction: 'Matter is anything that has mass and occupies space. Water, air, soil, stones and cooking oil are examples of matter. Matter commonly exists as a solid, liquid or gas. Heating and cooling can change a substance from one state to another.',
    objectives: [
      'Define matter and name its three common states.',
      'Describe the properties of solids, liquids and gases.',
      'Explain melting, freezing, evaporation, boiling and condensation.',
      'Relate changes of state to everyday examples.'
    ],
    keyTerms: [
      'Matter: anything that has mass and occupies space.',
      'Solid: a state of matter with a fixed shape and fixed volume.',
      'Liquid: a state of matter with a fixed volume but no fixed shape.',
      'Gas: a state of matter with no fixed shape or fixed volume.',
      'Evaporation: the change of a liquid into gas at its surface.',
      'Condensation: the change of a gas into a liquid.'
    ],
    sections: [
      LessonSection(heading: 'Solids, liquids and gases', body: 'A solid keeps its own shape and volume. Its particles are close together and mainly vibrate in fixed positions. A liquid has a fixed volume but takes the shape of its container because its particles can move past one another. A gas spreads out to fill its container; its particles are far apart and move freely. Air is a mixture of gases and is matter even though it cannot usually be seen.', localExample: 'A stone is a solid, water in a cup is a liquid, and the air inside a football is a gas. The football becomes firm because the gas inside occupies space.'),
      LessonSection(heading: 'Changes caused by heating', body: 'When a solid is heated enough, it may melt and become a liquid. When a liquid is heated, it may evaporate from its surface. At its boiling point, bubbles form throughout the liquid. The boiling point depends on the substance and surrounding pressure. Heating gives particles more energy so they move more freely.'),
      LessonSection(heading: 'Changes caused by cooling', body: 'When a liquid loses enough heat, it may freeze and become a solid. When a gas cools, it may condense into a liquid. These changes are physical changes: the substance remains the same substance. Water vapour condensing on a cool surface forms liquid water.', localExample: 'Water droplets may form on the outside of a cold bottle on a warm day. The droplets come from water vapour in the surrounding air that has cooled at the bottle surface.'),
      LessonSection(heading: 'Evaporation in daily life', body: 'Evaporation happens at the surface of a liquid and can take place below the boiling point. It is faster when the surface area is larger, the air is warmer, or moving air carries vapour away. This explains why wet clothes often dry faster when spread out in sunshine and a breeze. Evaporation can cause cooling because the faster-moving particles escape first.')
    ],
    activity: 'Put equal small amounts of water on two labelled plates. Spread the water on one plate over a larger area. Place both in a safe, supervised location and compare how quickly they dry. Record the conditions and explain why the larger surface may dry faster. Do not heat water as part of this activity.',
    homework: [
      'Define matter and give three examples.',
      'State two properties each of solids, liquids and gases.',
      'Explain the difference between evaporation and boiling.',
      'Name the changes of state that occur during melting, freezing and condensation.',
      'Explain why wet clothes dry faster when spread out.'
    ],
    questions: [
      QuizQuestion(question: 'Which state of matter has a fixed volume but takes the shape of its container?', options: ['Solid', 'Liquid', 'Gas', 'Vacuum'], correctIndex: 1, explanation: 'A liquid keeps its volume but flows to take the shape of its container.'),
      QuizQuestion(question: 'The change from a solid to a liquid is called:', options: ['Freezing', 'Condensation', 'Melting', 'Evaporation'], correctIndex: 2, explanation: 'Melting occurs when a solid gains heat and becomes a liquid.'),
      QuizQuestion(question: 'Water droplets forming on the outside of a cold bottle are an example of:', options: ['Condensation', 'Boiling', 'Melting', 'Freezing'], correctIndex: 0, explanation: 'Water vapour in the air cools at the bottle surface and condenses into liquid droplets.'),
      QuizQuestion(question: 'Which condition usually makes evaporation faster?', options: ['A smaller exposed surface', 'Still, cool air', 'A larger exposed surface', 'Keeping the liquid covered'], correctIndex: 2, explanation: 'A larger exposed surface allows more liquid particles to escape into the air.')
    ],
  ),
  'Force and Motion': LearningLesson(
    title: 'Force and Motion', subject: 'Science', grade: 7, duration: '35 minutes',
    introduction: 'A force is a push or a pull. Forces can start or stop movement, change the speed or direction of a moving object, or change its shape. Motion describes a change in the position of an object over time.',
    objectives: [
      'Define force and motion using everyday examples.',
      'Describe how forces can change the movement or shape of objects.',
      'Identify gravity and friction as common forces.',
      'Calculate simple speed using distance divided by time.'
    ],
    keyTerms: [
      'Force: a push or pull that can change an object’s motion or shape.',
      'Motion: a change in position over time.',
      'Friction: a force that opposes movement between surfaces in contact.',
      'Gravity: the force that attracts objects towards the Earth.',
      'Speed: the distance travelled in a given time.'
    ],
    sections: [
      LessonSection(heading: 'Effects of a force', body: 'A force may make a stationary object move, make a moving object stop, change its speed, change its direction or change its shape. Kicking a stationary ball makes it move. Applying the brakes slows a bicycle. Squeezing a soft sponge changes its shape. The size and direction of a force matter.', localExample: 'A farmer pushes a wheelbarrow to move harvested vegetables. A stronger push may make it accelerate, while pulling the handles in a different direction changes its path.'),
      LessonSection(heading: 'Gravity and friction', body: 'Gravity pulls objects towards the Earth. It makes a dropped object fall and helps keep people and objects on the ground. Friction acts between surfaces that touch and opposes sliding or rolling. Friction can help us walk without slipping and help bicycle brakes work, but too much friction can cause wear and unwanted heating.', localExample: 'A bicycle tyre needs grip on the road. A smooth, wet or muddy surface may reduce grip and make slipping more likely.'),
      LessonSection(heading: 'Balanced and unbalanced forces', body: 'When forces on an object are balanced, they do not cause a change in its motion. A book resting on a table has its weight acting downwards and the table supporting it upwards. When forces are unbalanced, the object may speed up, slow down or change direction.'),
      LessonSection(heading: 'Distance, time and speed', body: 'Speed tells us how far an object travels in a given time. Speed = distance ÷ time. If a learner walks 60 metres in 30 seconds, the average speed is 60 ÷ 30 = 2 metres per second (m/s). Always include units and use the same time unit throughout a calculation.')
    ],
    activity: 'Mark a safe, straight distance of 10 metres with a teacher. Walk the distance while a partner measures the time. Calculate average speed using distance divided by time. Repeat at a comfortable pace and compare results. Do not run near roads or on slippery ground.',
    homework: [
      'Define force and motion.',
      'Give three examples of how a force can change an object.',
      'Explain one useful effect and one unwanted effect of friction.',
      'A student walks 100 metres in 50 seconds. Calculate the average speed.',
      'State the direction in which gravity pulls objects near the Earth.'
    ],
    questions: [
      QuizQuestion(question: 'A force is best described as:', options: ['A push or a pull', 'A type of fuel', 'A unit of time', 'A kind of matter'], correctIndex: 0, explanation: 'A force is a push or pull that can affect motion or shape.'),
      QuizQuestion(question: 'Which force helps a person walk without slipping?', options: ['Only magnetism', 'Friction', 'Evaporation', 'Condensation'], correctIndex: 1, explanation: 'Friction between footwear and the ground provides grip for walking.'),
      QuizQuestion(question: 'A learner travels 40 metres in 20 seconds. What is the average speed?', options: ['0.5 m/s', '2 m/s', '20 m/s', '60 m/s'], correctIndex: 1, explanation: 'Speed = distance ÷ time = 40 m ÷ 20 s = 2 m/s.'),
      QuizQuestion(question: 'Which force pulls objects towards the Earth?', options: ['Friction', 'Gravity', 'Air pressure only', 'Muscular force'], correctIndex: 1, explanation: 'Gravity attracts objects towards the Earth.')
    ],
  ),
  'Farm Operations and Cultural Practices': LearningLesson(
    title: 'Farm Operations and Cultural Practices', subject: 'Agriculture', grade: 7, duration: '40 minutes',
    introduction: 'Farm operations are the activities carried out to establish, manage and harvest crops. Cultural practices are the care and management activities used to help crops grow well and produce a good harvest. The correct operation and timing depend on the crop, season, soil and available resources.',
    objectives: [
      'Explain the meaning of farm operations and cultural practices.',
      'Identify common operations carried out before planting.',
      'Describe important crop-care practices after planting.',
      'Explain why timely and safe farm operations matter.'
    ],
    keyTerms: [
      'Land preparation: getting land ready for planting.',
      'Tillage: loosening or turning soil using suitable tools or equipment.',
      'Sowing: placing seeds in the soil.',
      'Thinning: removing excess seedlings to give the remaining plants enough space.',
      'Mulching: covering the soil surface with suitable material.',
      'Harvesting: collecting a crop when it is ready.'
    ],
    sections: [
      LessonSection(heading: 'Operations before planting', body: 'Land preparation may include clearing unwanted vegetation, removing rubbish, marking plots, making beds or ridges, and preparing seedbeds. Tillage can loosen soil and help prepare a suitable planting surface, but excessive disturbance can damage soil structure and increase erosion. Add well-decomposed organic manure or compost where suitable and follow safe handling practices.', localExample: 'A school garden may be divided into beds before the rainy season. Paths should be kept clear so learners can work without stepping on growing crops.'),
      LessonSection(heading: 'Planting operations', body: 'Select healthy seeds or planting materials suited to the local season and conditions. Plant at the recommended spacing and depth for the crop. Sowing too deeply, too shallowly or too closely can reduce establishment and growth. Water nursery beds or newly planted crops as needed, especially when rainfall is not reliable.'),
      LessonSection(heading: 'Crop-care practices', body: 'Thinning removes extra seedlings so that the remaining plants have enough space. Weeding reduces competition for water, light and nutrients. Mulching can reduce evaporation, suppress some weeds and protect the soil surface. Watering supplies moisture when rainfall is insufficient. Staking supports crops with weak stems or climbing growth. Pruning removes selected plant parts where appropriate for the crop.', localExample: 'In a vegetable garden, learners may weed around young okra, mulch suitable beds with dry plant material and water seedlings carefully when the soil becomes dry. Keep mulch away from direct contact with plant stems if it may encourage rotting or pests.'),
      LessonSection(heading: 'Harvesting and post-harvest care', body: 'Harvest crops at the correct stage for their intended use. Handle produce gently to reduce bruising and damage. Sort out rotten or damaged produce, keep harvested food clean and store it in a suitable dry, cool or well-ventilated place according to the crop. Clean tools after use and return them safely to storage.')
    ],
    activity: 'Visit a school or home garden with permission. Identify at least four operations already carried out or needed. Record each operation, the tool or material used, and how it helps the crop. Do not handle chemicals or sharp tools without teacher supervision.',
    homework: [
      'Define land preparation and cultural practices.',
      'List four operations that may be carried out before planting.',
      'Explain the purpose of thinning, weeding and mulching.',
      'State three ways to reduce damage to produce during harvesting.',
      'Why should farm operations be planned according to the season and crop?'
    ],
    questions: [
      QuizQuestion(question: 'Removing extra seedlings to give the remaining plants more space is called:', options: ['Thinning', 'Harvesting', 'Threshing', 'Storage'], correctIndex: 0, explanation: 'Thinning reduces overcrowding and gives the remaining plants more room to grow.'),
      QuizQuestion(question: 'Which practice covers the soil surface with suitable material?', options: ['Pruning', 'Mulching', 'Threshing', 'Winnowing'], correctIndex: 1, explanation: 'Mulching covers the soil and can reduce water loss and protect the soil surface.'),
      QuizQuestion(question: 'Why should harvested produce be handled gently?', options: ['To increase bruising', 'To reduce damage and spoilage', 'To make it heavier', 'To stop all ripening'], correctIndex: 1, explanation: 'Gentle handling reduces bruising and damage that can lead to spoilage.'),
      QuizQuestion(question: 'Which activity is normally done before seeds are planted?', options: ['Land preparation', 'Sorting harvested grain', 'Marketing produce', 'Storing the harvest'], correctIndex: 0, explanation: 'Land preparation makes the plot or seedbed ready for planting.')
    ],
  ),
  'Introduction to Farm Animals': LearningLesson(
    title: 'Introduction to Farm Animals', subject: 'Agriculture', grade: 7, duration: '40 minutes',
    introduction: 'Farm animals are kept by people for food, income, work, manure and other useful products. Common examples in The Gambia include cattle, goats, sheep, chickens, ducks and other poultry. Animals need suitable feed, clean water, shelter and proper care.',
    objectives: [
      'Name common farm animals found in The Gambia.',
      'Group farm animals using simple characteristics.',
      'State products and services obtained from farm animals.',
      'Describe basic animal needs and good care practices.'
    ],
    keyTerms: [
      'Livestock: domesticated animals kept for useful products or services.',
      'Ruminant: an animal with a specialised stomach that regurgitates food for further chewing.',
      'Poultry: domesticated birds kept mainly for eggs, meat or other useful purposes.',
      'Housing: shelter provided to protect animals and support their welfare.',
      'Husbandry: the care and management of farm animals.'
    ],
    sections: [
      LessonSection(heading: 'Examples and groups of farm animals', body: 'Farm animals include cattle, goats, sheep, pigs, rabbits and poultry such as chickens and ducks. Cattle, goats and sheep are ruminants: they chew cud and have a specialised digestive system. Chickens and ducks are poultry. Pigs and rabbits are non-ruminant animals. Different animals need different housing, feeding and management.', localExample: 'Many Gambian households keep goats, sheep or chickens. The type and number of animals kept depend on available space, feed, water, labour and the purpose of keeping them.'),
      LessonSection(heading: 'Uses of farm animals', body: 'Farm animals may provide meat, milk, eggs, hides and skins, manure and income. In some communities, cattle may also be used for work. Manure can be composted and applied to fields to improve soil organic matter. Animals should be raised and handled responsibly, with attention to their health and welfare.'),
      LessonSection(heading: 'Basic needs of animals', body: 'Animals need adequate clean water, suitable feed, shelter, space, ventilation and protection from extreme weather and predators. Feed should suit the species and age of the animal. Housing should be kept clean and dry, with enough room for animals to rest and move. Sick or injured animals should receive prompt attention from a trained animal-health worker or veterinary professional.'),
      LessonSection(heading: 'Good animal-care practices', body: 'Provide clean water every day, feed animals regularly, clean their housing and observe them for changes in appetite, movement or behaviour. Separate a sick animal safely when advised and seek qualified help. Follow local veterinary guidance on vaccination, parasite control and disease prevention. Wash hands after handling animals or manure and keep animal areas away from drinking-water sources.')
    ],
    activity: 'Make a table of four farm animals found in your community. For each animal, record its main use, the type of feed it may eat and one important care requirement. Observe animals from a safe distance and do not disturb them.',
    homework: [
      'Name five farm animals commonly kept in The Gambia.',
      'What is a ruminant? Give three examples.',
      'State four products or services obtained from farm animals.',
      'List five basic needs of farm animals.',
      'Give three practices that help keep farm animals healthy.'
    ],
    questions: [
      QuizQuestion(question: 'Which group includes common ruminant farm animals?', options: ['Cattle, goats and sheep', 'Chickens, ducks and turkeys', 'Fish, snails and bees', 'Pigs, rabbits and chickens'], correctIndex: 0, explanation: 'Cattle, goats and sheep are ruminants with specialised digestive systems.'),
      QuizQuestion(question: 'Which of these is a product obtained from poultry?', options: ['Eggs', 'Cotton fibre', 'Timber', 'Rubber'], correctIndex: 0, explanation: 'Poultry such as chickens and ducks can provide eggs and meat.'),
      QuizQuestion(question: 'Which is an essential daily need for farm animals?', options: ['Clean water', 'Plastic waste', 'Dirty bedding', 'No shelter in severe weather'], correctIndex: 0, explanation: 'Animals need access to adequate clean water every day.'),
      QuizQuestion(question: 'What should a farmer do when an animal appears seriously ill?', options: ['Ignore it', 'Give any human medicine', 'Seek advice from a trained animal-health worker', 'Mix it with all healthy animals without checking'], correctIndex: 2, explanation: 'A trained animal-health worker or veterinary professional can advise on safe diagnosis and treatment.')
    ],
  ),
};
