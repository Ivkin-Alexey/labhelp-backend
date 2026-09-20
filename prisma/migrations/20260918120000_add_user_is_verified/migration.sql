-- Флаг подтверждения пользователя админом. Применялась локально через db push,
-- поэтому создана вручную: SQL идентичен тому, что сгенерировал бы migrate dev

-- AlterTable
ALTER TABLE "User" ADD COLUMN     "isVerified" BOOLEAN NOT NULL DEFAULT false;

-- CreateIndex
CREATE INDEX "User_isVerified_idx" ON "User"("isVerified");
