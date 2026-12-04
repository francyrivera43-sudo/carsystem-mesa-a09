@echo off
echo Iniciando CarSystem 360 MVP...
if not exist .env (
  if exist .env.example (
    copy .env.example .env >nul
  )
)
call npm install
call npx prisma generate
call npx prisma db push
if exist prisma\seed.ts (
  call npx tsx prisma\seed.ts
) else if exist prisma\seed.js (
  call node prisma\seed.js
)
call npm run dev
