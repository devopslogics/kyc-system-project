<?php // database/migrations/2025_01_01_000100_create_kyc_forms_table.php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
public function up(): void {
Schema::create('kyc_forms', function (Blueprint $table) {
$table->id();
$table->foreignId('user_id')->constrained()->cascadeOnDelete(); //creator/admin
$table->string('title');
$table->uuid('slug')->unique(); // unique link id
$table->json('fields'); // [{key, label, required}]
$table->timestamps();
});
}
public function down(): void { Schema::dropIfExists('kyc_forms'); }
};
