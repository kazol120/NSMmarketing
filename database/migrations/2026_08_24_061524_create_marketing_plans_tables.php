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
        Schema::create('marketing_plans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->onDelete('cascade');
            $table->date('plan_date');
            $table->text('notes')->nullable();
            $table->timestamps();
        });

        Schema::create('marketing_plan_ready_product', function (Blueprint $table) {
            $table->id();
            $table->foreignId('marketing_plan_id')->constrained('marketing_plans')->onDelete('cascade');
            $table->foreignId('ready_product_id')->constrained('ready_products')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('marketing_plan_ready_product');
        Schema::dropIfExists('marketing_plans');
    }
};
