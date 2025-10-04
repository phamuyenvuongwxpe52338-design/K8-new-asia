<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class ChangeBannerToActivitiesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        DB::statement("ALTER TABLE `activities` MODIFY `banner` VARCHAR(255) NULL COMMENT '活动图片'");
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('activities', function (Blueprint $table) {
            DB::statement("ALTER TABLE `activities` MODIFY `banner` VARCHAR(255) NOT NULL COMMENT '活动图片'");
        });
    }
}
