import { z } from "zod";

const envSchema = z
  .object({
    NOTION_TOKEN: z.string(),
    NOTION_DATABASE_ID: z.string(),
  })
  .transform((env) => {
    return {
      notion: {
        token: env.NOTION_TOKEN,
        db_id: env.NOTION_DATABASE_ID,
      },
    };
  });

export const env = envSchema.parse(process.env);
export type Env = z.infer<typeof envSchema>;
