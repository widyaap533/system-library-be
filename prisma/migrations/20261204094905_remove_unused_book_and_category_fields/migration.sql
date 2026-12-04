/*
  Warnings:

  - You are about to drop the column `barcode` on the `book_copies` table. All the data in the column will be lost.
  - You are about to drop the column `bibid` on the `books` table. All the data in the column will be lost.
  - You are about to drop the column `call_number` on the `books` table. All the data in the column will be lost.
  - You are about to drop the column `default_access_type_id` on the `categories` table. All the data in the column will be lost.
  - You are about to alter the column `borrow_date` on the `loans` table. The data in that column could be lost. The data in that column will be cast from `DateTime(0)` to `DateTime`.
  - You are about to alter the column `due_date` on the `loans` table. The data in that column could be lost. The data in that column will be cast from `DateTime(0)` to `DateTime`.
  - You are about to alter the column `return_date` on the `loans` table. The data in that column could be lost. The data in that column will be cast from `DateTime(0)` to `DateTime`.
  - You are about to drop the `digital_contents` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `categories` DROP FOREIGN KEY `categories_default_access_type_id_fkey`;

-- DropForeignKey
ALTER TABLE `digital_contents` DROP FOREIGN KEY `digital_contents_book_id_fkey`;

-- DropIndex
DROP INDEX `book_copies_barcode_key` ON `book_copies`;

-- DropIndex
DROP INDEX `books_bibid_key` ON `books`;

-- DropIndex
DROP INDEX `books_call_number_idx` ON `books`;

-- AlterTable
ALTER TABLE `book_copies` DROP COLUMN `barcode`;

-- AlterTable
ALTER TABLE `books` DROP COLUMN `bibid`,
    DROP COLUMN `call_number`;

-- AlterTable
ALTER TABLE `categories` DROP COLUMN `default_access_type_id`;

-- AlterTable
ALTER TABLE `loans` MODIFY `borrow_date` DATETIME NOT NULL,
    MODIFY `due_date` DATETIME NOT NULL,
    MODIFY `return_date` DATETIME NULL;

-- DropTable
DROP TABLE `digital_contents`;
