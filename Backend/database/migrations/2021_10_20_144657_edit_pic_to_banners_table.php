<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class EditPicToBannersTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        DB::statement("ALTER TABLE `banners` MODIFY `pic` VARCHAR(255) NULL COMMENT '图片地址'");
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('banners', function (Blueprint $table) {
            DB::statement("ALTER TABLE `banners` MODIFY `pic` VARCHAR(255) NOT NULL COMMENT '图片地址'");
        });
    }
}
