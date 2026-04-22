-- Create Database
CREATE DATABASE IF NOT EXISTS quiz_app;
USE quiz_app;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  phone VARCHAR(20) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Categories Table
CREATE TABLE IF NOT EXISTS categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

-- Insert Categories
INSERT INTO categories (name, description) VALUES
('Science', 'Test your knowledge about Science'),
('History', 'Test your knowledge about History'),
('Geography', 'Test your knowledge about Geography');

-- Create Questions Table
CREATE TABLE IF NOT EXISTS questions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  category_id INT NOT NULL,
  question_text TEXT NOT NULL,
  option_a VARCHAR(255) NOT NULL,
  option_b VARCHAR(255) NOT NULL,
  option_c VARCHAR(255) NOT NULL,
  option_d VARCHAR(255) NOT NULL,
  correct_answer CHAR(1) NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Create Quiz Attempts Table
CREATE TABLE IF NOT EXISTS quiz_attempts (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  category_id INT NOT NULL,
  score INT,
  total_questions INT DEFAULT 10,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Create User Responses Table
CREATE TABLE IF NOT EXISTS user_responses (
  id INT PRIMARY KEY AUTO_INCREMENT,
  attempt_id INT NOT NULL,
  question_id INT NOT NULL,
  selected_answer CHAR(1),
  is_correct BOOLEAN,
  FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id),
  FOREIGN KEY (question_id) REFERENCES questions(id)
);

-- Insert Science Questions (50 questions)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer) VALUES
(1, 'What is the chemical symbol for Gold?', 'Go', 'Gd', 'Au', 'Ag', 'C'),
(1, 'What is the smallest unit of life?', 'Atom', 'Molecule', 'Cell', 'Tissue', 'C'),
(1, 'Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B'),
(1, 'What is the speed of light?', '300,000 km/s', '150,000 km/s', '450,000 km/s', '600,000 km/s', 'A'),
(1, 'What gas do plants absorb from the atmosphere?', 'Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen', 'C'),
(1, 'What is the hardest natural substance on Earth?', 'Gold', 'Iron', 'Diamond', 'Platinum', 'C'),
(1, 'How many bones does an adult human have?', '186', '206', '226', '246', 'B'),
(1, 'What is the process by which plants make their own food?', 'Respiration', 'Photosynthesis', 'Fermentation', 'Digestion', 'B'),
(1, 'Which element has the atomic number 1?', 'Helium', 'Hydrogen', 'Lithium', 'Beryllium', 'B'),
(1, 'What is the powerhouse of the cell?', 'Nucleus', 'Mitochondria', 'Ribosome', 'Chloroplast', 'B'),
(1, 'What is the boiling point of water at sea level?', '90 degrees C', '100 degrees C', '110 degrees C', '120 degrees C', 'B'),
(1, 'What is the SI unit of force?', 'Joule', 'Newton', 'Watt', 'Pascal', 'B'),
(1, 'How many sides does a hexagon have?', '5', '6', '7', '8', 'B'),
(1, 'What is the process of water turning into vapor?', 'Condensation', 'Evaporation', 'Sublimation', 'Freezing', 'B'),
(1, 'What percentage of the Earth''s atmosphere is oxygen?', '11%', '21%', '31%', '41%', 'B'),
(1, 'What is the study of earthquakes called?', 'Seismology', 'Geology', 'Volcanology', 'Mineralogy', 'A'),
(1, 'What is the most abundant gas in Earth''s atmosphere?', 'Oxygen', 'Nitrogen', 'Argon', 'Carbon Dioxide', 'B'),
(1, 'What do we call the breaking down of food into simpler substances?', 'Synthesis', 'Digestion', 'Absorption', 'Metabolism', 'B'),
(1, 'What is the smallest country in the world?', 'Monaco', 'Liechtenstein', 'Vatican City', 'San Marino', 'C'),
(1, 'What is the main constituent of natural gas?', 'Ethane', 'Propane', 'Methane', 'Butane', 'C'),
(1, 'How many chambers does a human heart have?', '2', '3', '4', '5', 'C'),
(1, 'What is the study of fungi called?', 'Botany', 'Mycology', 'Zoology', 'Ornithology', 'B'),
(1, 'What is the freezing point of water in Celsius?', '-5', '0', '5', '10', 'B'),
(1, 'What is the formula for calculating speed?', 'Distance + Time', 'Distance - Time', 'Distance / Time', 'Distance * Time', 'C'),
(1, 'What is the most common element in the universe?', 'Helium', 'Hydrogen', 'Oxygen', 'Carbon', 'B'),
(1, 'What is the process of organisms changing over time?', 'Mutation', 'Evolution', 'Selection', 'Adaptation', 'B'),
(1, 'How many ribs does a human have?', '12', '24', '30', '42', 'A'),
(1, 'What is the study of the heart called?', 'Cardiology', 'Dermatology', 'Neurology', 'Gastroenterology', 'A'),
(1, 'What gas is released by plants during photosynthesis?', 'Carbon Dioxide', 'Nitrogen', 'Oxygen', 'Hydrogen', 'C'),
(1, 'What is the pH of pure water?', '5', '6', '7', '8', 'C'),
(1, 'What is the study of rocks called?', 'Petrology', 'Seismology', 'Volcanology', 'Mineralogy', 'A'),
(1, 'What does DNA stand for?', 'Deoxyribonucleic Acid', 'Diribonucleic Acid', 'Deoxyribose Nucleic Acid', 'Deoxy Ribonucleotide Acid', 'A'),
(1, 'What is the speed of sound in air at 20°C?', '300 m/s', '343 m/s', '400 m/s', '450 m/s', 'B'),
(1, 'What is the largest organ in the human body?', 'Heart', 'Brain', 'Liver', 'Skin', 'D'),
(1, 'What is the study of stars called?', 'Astronomy', 'Astrology', 'Cosmology', 'Astrophysics', 'A'),
(1, 'How many electrons does a carbon atom have?', '4', '6', '8', '12', 'B'),
(1, 'What is the most abundant mineral in the Earth''s crust?', 'Quartz', 'Feldspar', 'Mica', 'Calcite', 'B'),
(1, 'What is the study of light called?', 'Optics', 'Acoustics', 'Mechanics', 'Thermodynamics', 'A'),
(1, 'What is the process of converting ice directly to vapor?', 'Melting', 'Evaporation', 'Sublimation', 'Deposition', 'C'),
(1, 'What is the SI unit of energy?', 'Erg', 'Joule', 'Calorie', 'Watt', 'B'),
(1, 'How many chromosomes does a human have?', '46', '48', '50', '52', 'A'),
(1, 'What is the study of insects called?', 'Entomology', 'Arachnology', 'Ornithology', 'Herpetology', 'A'),
(1, 'What is the main source of energy for the Earth?', 'Wind', 'Water', 'Sun', 'Geothermal', 'C'),
(1, 'What is the formula for photosynthesis?', '6CO2 + 6H2O → C6H12O6 + 6O2', '6CO2 + 6O2 → C6H12O6 + 6H2O', 'C6H12O6 + 6O2 → 6CO2 + 6H2O', 'C6H12O6 + 6CO2 → 6O2 + 6H2O', 'A'),
(1, 'What is the most dense element?', 'Lead', 'Mercury', 'Osmium', 'Tungsten', 'C'),
(1, 'What is the study of living things called?', 'Biology', 'Chemistry', 'Physics', 'Geology', 'A'),
(1, 'How many valence electrons does oxygen have?', '4', '6', '8', '2', 'B'),
(1, 'What is the largest moon of Jupiter?', 'Europa', 'Ganymede', 'Io', 'Callisto', 'B');

-- Insert History Questions (50 questions)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer) VALUES
(2, 'In which year did World War II end?', '1943', '1944', '1945', '1946', 'C'),
(2, 'Who was the first President of the United States?', 'Thomas Jefferson', 'George Washington', 'John Adams', 'Benjamin Franklin', 'B'),
(2, 'In which year did the Titanic sink?', '1910', '1912', '1914', '1916', 'B'),
(2, 'Who wrote the Declaration of Independence?', 'Benjamin Franklin', 'John Adams', 'Thomas Jefferson', 'James Madison', 'C'),
(2, 'In which year did the Berlin Wall fall?', '1987', '1988', '1989', '1990', 'C'),
(2, 'Who was the first Emperor of Rome?', 'Julius Caesar', 'Augustus', 'Nero', 'Marcus Aurelius', 'B'),
(2, 'In which year did Columbus reach the Americas?', '1490', '1491', '1492', '1493', 'C'),
(2, 'Who invented the printing press?', 'Leonardo da Vinci', 'Johannes Gutenberg', 'Michelangelo', 'Galileo', 'B'),
(2, 'In which year did the American Civil War begin?', '1859', '1860', '1861', '1862', 'C'),
(2, 'Who was the first President of India?', 'Jawaharlal Nehru', 'Rajendra Prasad', 'Sardar Vallabhbhai Patel', 'Maulana Abul Kalam Azad', 'B'),
(2, 'In which year did India gain independence?', '1945', '1946', '1947', '1948', 'C'),
(2, 'Who was the first female Prime Minister of the UK?', 'Keir Starmer', 'Margaret Thatcher', 'Clement Attlee', 'David Cameron', 'B'),
(2, 'In which year was the French Revolution?', '1787', '1788', '1789', '1790', 'C'),
(2, 'Who discovered America?', 'Vasco da Gama', 'Christopher Columbus', 'Amerigo Vespucci', 'Ferdinand Magellan', 'B'),
(2, 'In which year did World War I begin?', '1912', '1913', '1914', '1915', 'C'),
(2, 'Who was the first Soviet Union leader?', 'Leon Trotsky', 'Vladimir Lenin', 'Joseph Stalin', 'Nikita Khrushchev', 'B'),
(2, 'In which year did the Renaissance begin?', '13th century', '14th century', '15th century', '16th century', 'B'),
(2, 'Who was the longest reigning British monarch before Elizabeth II?', 'King George III', 'Queen Victoria', 'King William IV', 'King George V', 'B'),
(2, 'In which year did the Ancient Roman Republic end?', '27 BC', '50 BC', '100 BC', '150 BC', 'A'),
(2, 'Who was the famous Chinese warrior and strategist?', 'Sun Tzu', 'Confucius', 'Laozi', 'Mencius', 'A'),
(2, 'In which year did Napoleon die?', '1819', '1820', '1821', '1822', 'C'),
(2, 'Who was the first King of England?', 'William the Conqueror', 'Alfred the Great', 'Richard the Lionheart', 'King John', 'A'),
(2, 'In which year was the Magna Carta signed?', '1213', '1214', '1215', '1216', 'C'),
(2, 'Who was the Queen that ruled for 45 years?', 'Elizabeth I', 'Mary I', 'Anne', 'Victoria', 'A'),
(2, 'In which year did the Chinese Dynasty system end?', '1910', '1911', '1912', '1913', 'B'),
(2, 'Who built the Great Wall of China?', 'Qin Dynasty', 'Ming Dynasty', 'Han Dynasty', 'Tang Dynasty', 'A'),
(2, 'In which year did the Holocaust occur?', '1933-1945', '1920-1930', '1945-1950', '1950-1960', 'A'),
(2, 'Who was the leader of Nazi Germany?', 'Benito Mussolini', 'Adolf Hitler', 'Francisco Franco', 'Hideki Tojo', 'B'),
(2, 'In which year did the moon landing occur?', '1968', '1969', '1970', '1971', 'B'),
(2, 'Who was the first Pope of the Catholic Church?', 'Pope Gregory', 'Saint Peter', 'Pope Leo', 'Pope John', 'B'),
(2, 'In which year was the Byzantine Empire established?', '300 AD', '330 AD', '360 AD', '390 AD', 'B'),
(2, 'Who was the founder of Islam?', 'Muhammad', 'Abraham', 'Moses', 'Jesus', 'A'),
(2, 'In which year did the Ottoman Empire fall?', '1918', '1919', '1920', '1922', 'D'),
(2, 'Who was the famous military leader Alexander the Great?', 'Macedonian', 'Greek', 'Persian', 'Egyptian', 'A'),
(2, 'In which year did the Spanish Inquisition end?', '1808', '1809', '1810', '1811', 'A'),
(2, 'Who was the first Pope?', 'Saint Peter', 'Saint Paul', 'Saint John', 'Saint Andrew', 'A'),
(2, 'In which year did Japan surrender in WWII?', '1944', '1945', '1946', '1947', 'B'),
(2, 'Who designed the US Capitol building?', 'Thomas Jefferson', 'Benjamin Latrobe', 'William Thornton', 'Charles L''Enfant', 'C'),
(2, 'In which year was the English Civil War?', '1640-1651', '1641-1652', '1642-1653', '1643-1654', 'C'),
(2, 'Who was the greatest conquerer of the Persian Empire?', 'Cyrus the Great', 'Darius I', 'Alexander the Great', 'Xerxes', 'C'),
(2, 'In which year did the Korean War start?', '1948', '1949', '1950', '1951', 'C'),
(2, 'Who invented the steam engine?', 'George Stephenson', 'James Watt', 'Thomas Newcomen', 'Isaac Newton', 'B'),
(2, 'In which year did the American Revolution start?', '1774', '1775', '1776', '1777', 'B'),
(2, 'Who was the ruler of Egypt known as Pharaoh?', 'Julius Caesar', 'Cleopatra', 'Ramses II', 'Tutankhamun', 'C'),
(2, 'In which century did the Dark Ages occur?', '3rd-8th', '5th-10th', '7th-12th', '9th-14th', 'B'),
(2, 'Who was the founder of the Byzantine Empire?', 'Constantine I', 'Augustus', 'Diocletian', 'Theodosius', 'A'),
(2, 'In which year did the Texas Revolution occur?', '1834', '1835', '1836', '1837', 'C'),
(2, 'Who was the famous Aboriginal leader?', 'Pemulwuy', 'Windradyne', 'Jandamarra', 'Namok', 'A'),
(2, 'In which year was the Treaty of Versailles signed?', '1918', '1919', '1920', '1921', 'B'),
(2, 'Who was the founder of Buddhism?', 'Confucius', 'Buddha', 'Laozi', 'Jesus Christ', 'B');

-- Insert Geography Questions (50 questions)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer) VALUES
(3, 'What is the capital of France?', 'Lyon', 'Paris', 'Marseille', 'Nice', 'B'),
(3, 'What is the largest country in the world by area?', 'Canada', 'United States', 'Russia', 'China', 'C'),
(3, 'What is the capital of Japan?', 'Osaka', 'Kyoto', 'Tokyo', 'Yokohama', 'C'),
(3, 'Which continent is the largest by area?', 'Africa', 'Antarctica', 'Asia', 'Europe', 'C'),
(3, 'What is the longest river in the world?', 'Amazon', 'Nile', 'Yangtze', 'Mississippi', 'B'),
(3, 'What is the capital of Australia?', 'Sydney', 'Melbourne', 'Canberra', 'Brisbane', 'C'),
(3, 'Which ocean is the largest?', 'Atlantic', 'Indian', 'Arctic', 'Pacific', 'D'),
(3, 'What is the capital of Brazil?', 'Rio de Janeiro', 'Sao Paulo', 'Brasilia', 'Salvador', 'C'),
(3, 'What is the highest mountain in the world?', 'K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse', 'B'),
(3, 'What is the capital of Canada?', 'Toronto', 'Vancouver', 'Ottawa', 'Montreal', 'C'),
(3, 'Which country has the most islands?', 'Philippines', 'Indonesia', 'Sweden', 'Finland', 'B'),
(3, 'What is the capital of South Africa?', 'Cape Town', 'Johannesburg', 'Pretoria', 'Durban', 'C'),
(3, 'What is the smallest continent?', 'Antarctica', 'Australia', 'Europe', 'South America', 'B'),
(3, 'What is the capital of Egypt?', 'Alexandria', 'Cairo', 'Giza', 'Luxor', 'B'),
(3, 'Which desert is the largest in the world?', 'Gobi Desert', 'Kalahari Desert', 'Sahara Desert', 'Arabian Desert', 'C'),
(3, 'What is the capital of India?', 'Mumbai', 'Kolkata', 'New Delhi', 'Bangalore', 'C'),
(3, 'What is the most populated country?', 'India', 'China', 'United States', 'Indonesia', 'B'),
(3, 'What is the capital of Germany?', 'Munich', 'Hamburg', 'Berlin', 'Frankfurt', 'C'),
(3, 'Which lake is the largest freshwater lake?', 'Lake Baikal', 'Lake Superior', 'Lake Tanganyika', 'Lake Malawi', 'B'),
(3, 'What is the capital of Mexico?', 'Cancun', 'Mexico City', 'Guadalajara', 'Monterrey', 'B'),
(3, 'What is the lowest point on Earth?', 'Dead Sea', 'Mariana Trench', 'Death Valley', 'Lake Assal', 'B'),
(3, 'What is the capital of Russia?', 'St. Petersburg', 'Moscow', 'Novosibirsk', 'Yekaterinburg', 'B'),
(3, 'Which country is the most populous in Africa?', 'Ethiopia', 'Nigeria', 'Egypt', 'Democratic Republic of Congo', 'B'),
(3, 'What is the capital of Italy?', 'Venice', 'Milan', 'Rome', 'Florence', 'C'),
(3, 'What is the hottest place on Earth?', 'Death Valley', 'Dallol', 'Lut Desert', 'Kebili', 'C'),
(3, 'What is the capital of Spain?', 'Barcelona', 'Madrid', 'Valencia', 'Seville', 'B'),
(3, 'Which is the deepest lake in the world?', 'Lake Superior', 'Lake Baikal', 'Lake Tanganyika', 'Lake Michigan', 'B'),
(3, 'What is the capital of Greece?', 'Thessaloniki', 'Athens', 'Patras', 'Heraklion', 'B'),
(3, 'What is the capital of Thailand?', 'Chiang Mai', 'Bangkok', 'Phuket', 'Pattaya', 'B'),
(3, 'What is the capital of Indonesia?', 'Surabaya', 'Jakarta', 'Bandung', 'Medan', 'B'),
(3, 'Which country has the highest number of time zones?', 'Russia', 'France', 'United States', 'China', 'B'),
(3, 'What is the capital of Turkey?', 'Istanbul', 'Ankara', 'Izmir', 'Antalya', 'B'),
(3, 'What is the coldest place on Earth?', 'Siberia', 'Greenland', 'Antarctica', 'Northern Canada', 'C'),
(3, 'What is the capital of South Korea?', 'Busan', 'Seoul', 'Incheon', 'Daegu', 'B'),
(3, 'Which mountain range is the longest?', 'Rocky Mountains', 'Andes Mountains', 'Himalayas', 'Alps', 'B'),
(3, 'What is the capital of Sweden?', 'Gothenburg', 'Stockholm', 'Malmo', 'Uppsala', 'B'),
(3, 'What is the capital of Argentina?', 'Cordoba', 'Buenos Aires', 'Mendoza', 'La Plata', 'B'),
(3, 'Which ocean is the smallest?', 'Atlantic', 'Indian', 'Arctic', 'Pacific', 'C'),
(3, 'What is the capital of Poland?', 'Krakow', 'Warsaw', 'Gdansk', 'Wroclaw', 'B'),
(3, 'What is the capital of Chile?', 'Valparaiso', 'Santiago', 'Concepcion', 'Valdivia', 'B'),
(3, 'Which is the largest desert in Asia?', 'Gobi Desert', 'Arabian Desert', 'Taklamakan Desert', 'Kara Kum Desert', 'C'),
(3, 'What is the capital of Norway?', 'Bergen', 'Oslo', 'Trondheim', 'Stavanger', 'B'),
(3, 'What is the most visited country by tourists?', 'Spain', 'France', 'Italy', 'China', 'B'),
(3, 'What is the capital of Portugal?', 'Porto', 'Lisbon', 'Faro', 'Covilha', 'B'),
(3, 'Which continent is the coldest?', 'Greenland', 'Antarctica', 'Asia', 'North America', 'B'),
(3, 'What is the capital of Belgium?', 'Antwerp', 'Brussels', 'Ghent', 'Bruges', 'B'),
(3, 'What is the capital of Netherlands?', 'Rotterdam', 'Amsterdam', 'Utrecht', 'The Hague', 'B'),
(3, 'Which waterfall is the highest in the world?', 'Yosemite Falls', 'Angel Falls', 'Niagara Falls', 'Victoria Falls', 'B'),
(3, 'What is the capital of New Zealand?', 'Auckland', 'Wellington', 'Christchurch', 'Hamilton', 'B');

-- Create indexes for better query performance
CREATE INDEX idx_category_id ON questions(category_id);
CREATE INDEX idx_user_id ON quiz_attempts(user_id);
CREATE INDEX idx_attempt_id ON user_responses(attempt_id);
