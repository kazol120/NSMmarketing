<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('daily_reports', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->string('customer_name');
            $table->string('phone_number');
            $table->foreignId('area_id')->constrained('areas')->onDelete('restrict');
            $table->string('store_or_organization_name');
            $table->string('ward_no')->nullable();
            $table->string('address');
            $table->foreignId('customer_designation_id')->constrained('customer_designations')->onDelete('restrict');
            $table->foreignId('project_category_id')->constrained('project_categories')->onDelete('restrict');
            $table->enum('signal', ['red', 'blue', 'green']);
            $table->date('report_date');
            $table->text('notes')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('daily_reports');
    }
};
