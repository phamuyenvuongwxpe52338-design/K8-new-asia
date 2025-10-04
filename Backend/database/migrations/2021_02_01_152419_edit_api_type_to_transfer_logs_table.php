<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class EditApiTypeToTransferLogsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        DB::statement("ALTER TABLE `transfer_logs` CHANGE `api_type` `api_type` VARCHAR(50) COMMENT 'api账户类型'");
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('transfer_logs', function (Blueprint $table) {
            DB::statement("ALTER TABLE `transfer_logs` CHANGE `api_type` `api_type` INT COMMENT 'api账户类型'");
        });
    }
}
