# String Calculator Kata (Ruby)

This project is an implementation of the **String Calculator TDD Kata** in Ruby, built using **RSpec** for testing.

---

## ⚙️ Setup & Run

1. Clone the repo:
   ```bash
   git clone https://github.com/your-username/string_calculator_kata.git
   cd string_calculator_kata
   ```

2. Install dependencies:
   ```bash
   bundle install
   ```

3. Run all tests:
   ```bash
   rspec
   ```

4. Run a specific test file:
   ```bash
   rspec spec/string_calculator_spec.rb
   ```

---

## 📦 Dependencies

- **Ruby** (>= 3.0 recommended)
- **Bundler**
- **RSpec** (~> 3.12)

Install gems with:
```bash
bundle install
```

---

## 📂 Project Structure

```
.
├── lib
│   └── string_calculator.rb        # Implementation
├── spec
│   ├── string_calculator_spec.rb   # Tests
│   └── spec_helper.rb              # RSpec configuration
├── .rspec                          # RSpec options
├── Gemfile                         # Gem dependencies
├── Rakefile                        # Optional Rake tasks
└── README.md
```

---

## ⚡ Notes
- Built step by step using **TDD**.
- All kata rules from [Roy Osherove’s String Calculator Kata](https://osherove.com/tdd-kata-1) are implemented.
- Tested with **RSpec**.
- `.rspec` file contains default RSpec options (e.g. `--format documentation`).
- `spec/spec_helper.rb` is included for RSpec setup.

---