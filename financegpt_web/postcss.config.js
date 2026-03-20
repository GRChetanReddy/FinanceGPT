import { type Config } from "tailwindcss/types";

const config = {
  plugins: [require("tailwindcss"), require("autoprefixer")],
} satisfies Config;

export default config;
