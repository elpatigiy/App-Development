/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        background: "#00180e",
        foreground: "#c4ecd6",
        primary: {
          DEFAULT: "#dac49b",
          dark: "#bca67d",
        },
        forest: {
          DEFAULT: "#00180e",
          light: "#002114",
          lighter: "#0b3022",
          highest: "#183b2c",
        },
        secondary: "#a8cfba",
        error: "#ffb4ab",
      },
      fontFamily: {
        sans: ["Inter", "sans-serif"],
        display: ["Manrope", "sans-serif"],
      },
    },
  },
  plugins: [],
};
