# Just for fun

A collection of entertaining terminal scripts and such.

## input.sh

A Hollywood-style "hacker" terminal simulation that mimics the over-the-top computer interfaces you see in movies and TV shows.

### What it does

This script creates an immersive terminal experience that runs through a complete sequence of fake system errors, recoveries, and diagnostics before dramatically shutting down.

### How it works (step-by-step)

Just enter fake passwords and codes, hit enter, and add some dramatic gasps for effect.  Here are the complete details:

1. **Initialization (3 seconds)**
   - Shows "SECURE TERMINAL v3.7.2" header with ASCII box
   - Animated spinners for "Initializing system", "Loading security protocols", "Establishing secure connection"
   - Displays "System ready"

2. **Network Monitoring (4 seconds)**
   - Header: "=== MONITORING NETWORK TRAFFIC ==="
   - Random code scrolls rapidly (decrypting keys, bypassing firewalls, scanning ports, etc.)

3. **First Error - Critical Error**
   - Screen glitches with flashing "ERROR" text
   - Large ASCII art displays "CRITICAL ERROR"
   - Shows security breach warning with random IP address
   - Blinking cursor appears at prompt

4. **First User Interaction**
   - Prompt: ">>> ENTER RECOVERY CODE:"
   - User types anything (characters appear as dots: ●●●●)
   - User presses Enter to continue

5. **Data Recovery (6 seconds)**
   - Animated green success box: "✓ DATA RECOVERED ✓"
   - Progress bar: "Restoring system integrity..." (fills to 100%)
   - Three checkmarks appear: Access granted, Firewall restored, All systems operational

6. **Resume Operations (3 seconds)**
   - Header: "=== RESUMING OPERATIONS ==="
   - More scrolling code

7. **Second User Interaction**
   - Prompt: "Press ENTER to continue monitoring..."
   - User presses Enter

8. **Deep System Scan (10 seconds)**
   - Header: "=== DEEP SYSTEM SCAN IN PROGRESS ==="
   - Extended scrolling code sequence

9. **Second Error - System Overload**
   - Warning buildup: "System temperature rising", "CPU usage at 98%", "Memory buffer overflow"
   - Screen flashes with red warning symbols (⚠)
   - Large ASCII art displays "SYSTEM OVERLOAD"
   - Shows kernel panic, database corruption, emergency shutdown warnings
   - Fake error codes scroll: "[ERR 0x...] Segmentation fault..."

10. **Third User Interaction**
    - Prompt: ">>> ENTER DIAGNOSTIC CODE TO REPAIR SYSTEM:"
    - User types anything (characters appear as dots: ●●●●)
    - User presses Enter to continue

11. **System Repair (6 seconds)**
    - "Running system diagnostics..."
    - Three progress bars sequentially fill:
      - "Rebuilding database indices..."
      - "Defragmenting memory sectors..."
      - "Verifying kernel integrity..."
    - Large ASCII art displays "REPAIRED"
    - Three checkmarks: System diagnostics complete, All errors resolved, Ready to resume operations

12. **Final Sequence (15 seconds)**
    - Header: "=== SYSTEM STABILIZING ==="
    - Extended scrolling code

13. **Shutdown**
    - "ABORTING..." (appears three times with pauses)
    - Screen clears
    - Only a blinking cursor remains

### Features

- Colorful terminal output (cyan, red, green, yellow)
- Hidden cursor during animations
- Animated progress bars with █ and ░ characters
- Spinning loader animations (⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏)
- Glitch effects
- Password-style masked input
- Dramatic shutdown sequence

### Usage

Make the script executable and run it:

```bash
chmod +x input.sh
./input.sh
```

Press `Ctrl+C` at any time to exit early.

**Total runtime:** Approximately 1-2 minutes depending on user interaction speed.

### Requirements

- Bash shell
- Terminal with color support
- `tput` command (usually pre-installed)

### Notes

This script is purely for entertainment and creates no actual security threats or system changes. All "errors" and "hacks" are simulated visual effects.

Perfect for:
- Pranking friends
- Movie props
- Making yourself look like a Hollywood hacker
- Messing with the person next to you on the airplane
- Having fun in the terminal
