<?php // database/migrations/2025_01_01_000300_create_kyc_images_table.php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
public function up(): void {
Schema::create('kyc_images', function (Blueprint $table) {
$table->id();
$table->foreignId('kyc_submission_id')->constrained('kyc_submissions')->cascadeOnDelete();
$table->string('field_key'); // matches "key" from kyc_forms.fields
$table->string('path'); // storage path
$table->timestamps();
});
}
public function down(): void { Schema::dropIfExists('kyc_images'); }
};
