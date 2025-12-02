<?php

namespace App\View\Components\Msg;

use Illuminate\View\Component;

class Success extends Component
{
    public $message;
    
    public function __construct($message = '')
    {
        $this->message = $message;
    }
    
    public function render()
    {
        return view('components.msg.success');
    }
}
