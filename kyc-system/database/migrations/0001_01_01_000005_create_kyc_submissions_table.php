<?php // database/migrations/2025_01_01_000200_create_kyc_submissions_table.php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
public function up(): void {
Schema::create('kyc_submissions', function (Blueprint $table) {
$table->id();
$table->foreignId('kyc_form_id')->constrained('kyc_forms')->cascadeOnDelete();
$table->string('reference')->nullable(); // optional user ref/name
$table->timestamps();
});
}
public function down(): void { Schema::dropIfExists('kyc_submissions'); }
};