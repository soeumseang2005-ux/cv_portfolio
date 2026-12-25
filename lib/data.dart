// All the text and pictures of the app. Edit this file to change your CV.

const name = 'Soeum Seang';
const firstName = 'Soeum';
const lastName = 'Seang';

const meta = [
  'Sen Sok, Phnom Penh',
  'Network Engineering, Year 4 at ITC',
  'Routing, switching and network security',
];
const currently = ('Network Engineering student', 'Institute of Technology of Cambodia');
const latest = ('Seanğ', 'English learning app');
const glance = [('Projects', 4), ('Jobs', 2), ('Languages', 4)];

const aboutPlace = 'Phnom Penh, Cambodia';
const aboutLead =
    'I\'m a dedicated fourth-year Network Engineering student at the Institute of Technology of Cambodia (ITC), looking for a hands-on IT or networking internship.';
const aboutMore =
    'I want to apply what I\'ve learned about routing, switching and network security in real environments, and help my team work efficiently.';
const facts = [
  ('Studying', 'Network Engineering, year 4'),
  ('Based in', 'Sen Sok, Phnom Penh'),
  ('Languages', 'Khmer (native), English, French, Chinese (learning)'),
  ('Interests', 'Robots, reading books, TikTok, Facebook, E-sports (MLBB)'),
];

class Entry {
  const Entry(this.label, this.title, this.place, this.points, {this.logo = ''});
  final String label, title, place, logo;
  final List<String> points;
}

const experience = [
  Entry('Internship · 3 months', 'Solar panel installer', 'Solar installation', [
    'Completed a 3-month internship installing solar panels.',
  ]),
  Entry('Aug – Oct · 2024 – 2025', 'Service staff', 'Restaurant', [
    'Managed customer orders accurately and efficiently in a fast-paced environment.',
    'Communicated clearly with kitchen staff to deliver food on time and keep customers satisfied.',
    'Built strong multitasking and problem-solving skills during peak hours.',
  ]),
];

const education = [
  Entry('University', 'Institute of Technology of Cambodia', 'Telecommunication and Network Engineering', [
    'Routing, switching and network security',
    'Operating systems, signals & systems, statistical analysis',
    'Python, Java and system design',
    'Teamwork and problem solving',
  ], logo: 'assets/images/itc.webp'),
  Entry('Language studies', 'CLÉ', 'Languages', ['English', 'French'], logo: 'assets/images/cle.webp'),
];

class Skill {
  const Skill(this.label, this.title, this.text, this.chips);
  final String label, title, text;
  final List<String> chips;
}

const skills = [
  Skill(
    'Network',
    'Networking',
    'Configuring and securing networks, and understanding the systems behind them.',
    ['Routing', 'Switching', 'Network Security', 'Operating Systems', 'Signals & Systems'],
  ),
  Skill('Build', 'Programming & IT', 'Writing code and designing systems to solve problems.', [
    'Python',
    'Java',
    'System Design',
    'Statistical Analysis',
    'GitHub',
  ]),
  Skill('Tools', 'Computer & AI', 'Tools I use for study, design and presentations.', [
    'Canva',
    'Gamma',
    'Microsoft Math',
    'Claude',
    'Gemini',
    'ChatGPT',
    'NotebookLM',
    'Copilot',
    'Nano Banana',
    'Google',
    'Word',
    'Excel',
  ]),
];

// Picture for each skill, from assets/logos.
const logos = {
  'Routing': 'routing',
  'Switching': 'switching',
  'Network Security': 'security',
  'Operating Systems': 'os',
  'Signals & Systems': 'signals',
  'Python': 'python',
  'Java': 'java',
  'System Design': 'design',
  'Statistical Analysis': 'stats',
  'GitHub': 'github',
  'Canva': 'canva',
  'Gamma': 'gamma',
  'Microsoft Math': 'microsoft-math',
  'Claude': 'claude',
  'Gemini': 'gemini',
  'ChatGPT': 'openai',
  'NotebookLM': 'notebooklm',
  'Copilot': 'copilot',
  'Google': 'google',
  'Word': 'word',
  'Excel': 'excel',
  'Nano Banana': 'nanobanana',
};

class Project {
  const Project(this.tag, this.title, this.text, this.image, this.points, {this.url = ''});
  final String tag, title, text, image, url;
  final List<String> points;
}

// Add url: 'https://...' to a project to show a "Live site" button.
const projects = [
  Project(
    'Web and mobile app',
    'Seanğ',
    'A friendly English learning app with A1–C2 grammar lessons, smart practice and mastery tests.',
    'assets/images/seang.webp',
    [
      'Structured grammar lessons from A1 to C2.',
      'Practice and mastery tests to check what you know.',
      'Friendly buddy characters that cheer learners on.',
    ],
  ),
  Project(
    'English study app',
    '52-Day English Plan',
    'A 52-day study plan with A1–C2 grammar lessons, smart practice, mastery tests and progress tracking.',
    'assets/images/plan52.webp',
    [
      'A day-by-day calendar that shows completed, in-progress and not-started days.',
      'Sections for reading, writing, listening, speaking and grammar.',
      'Mastery tests, quiz scores and overall course progress.',
    ],
  ),
  Project(
    'Robotics · ESP32',
    'Mecanum Robot Car',
    'A robot car that moves in any direction, with ultrasonic sensing, a front gripper and phone control over Wi-Fi.',
    'assets/images/robot.webp',
    [
      'Designed and assembled a motorized vehicle with Mecanum wheels for omnidirectional movement.',
      'Added an HC-SR04 ultrasonic sensor for real-time obstacle detection and automated navigation.',
      'Configured motor control boards and programmed an MG90S micro-servo for the front gripper.',
      'Troubleshot wiring and synchronized sensor data with motor outputs.',
    ],
  ),
  Project(
    'Institute of Technology of Cambodia',
    'Systems & Logic Optimization',
    'Simplifying digital logic and solving systems problems.',
    '',
    [
      'Evaluated and optimized digital logic expressions with Karnaugh maps.',
      'Solved complex Operating Systems and Signals & Systems problems to check theoretical models.',
    ],
  ),
];

const contactSub = 'Open to IT and networking internships.';
const contacts = [
  ('Email', 'soeumseang2005@gmail.com', 'mailto:soeumseang2005@gmail.com'),
  ('Phone', '+855 96 674 0375', 'tel:+855966740375'),
  ('GitHub', 'github.com/Zymor', 'https://github.com/Zymor'),
];
const reference =
    'Reference: Dr. Sokchenda Sreng, Head of the Department of Telecommunication and Network Engineering, ITC. Contact details on request.';
const footer = 'Network Engineer · Phnom Penh';
