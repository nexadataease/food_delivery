// chat.js (full, corrected)

// --- initial message (uses welcomeMessage from the page) ---
var initialMesssage = [{
    "recipient_id": "1650438650316",
    // store a JSON string so showMessages can JSON.parse it reliably
    "text": JSON.stringify([{
        "type": "text",
        "data": welcomeMessage,
        "date": ""
    }])
}];


// var ends

var isChatOpen = false;
var isChatConfirmOpen = false;
var $messages = document.querySelector('.messages-content'),
    d, h, m,
    i = 0;
var pageNo = 1;
var conversationChats = [];
var phoneInput = false;
var handoverInterval;
var previousHeight;

var phoneValue = "";
let run_app = false;

function getUUID() {
    var result, i, j;
    result = '';
    for (j = 0; j < 32; j++) {
        if (j == 8 || j == 12 || j == 16 || j == 20)
            result = result + '-';
        i = Math.floor(Math.random() * 16).toString(16).toUpperCase();
        result = result + i;
    }
    return result;
}

// page Onload activities (html,css and intitial messages loading , clearing session/variables , request for conversations depending on current service )
window.addEventListener('load', async function () {
    setTimeout(() => {  // To clear local storage after 1 hr ( 3600000 in ms) after page loading
        // localStorage.clear();
        // conversationChats = [];
    }, 3600000);

    // Always ensure UI injected (makes the script self-contained)
    if (!document.getElementById('chat-sec')) {
        pushHTML();
    }

    if (localStorage.getItem("currentService") == "chatbot") { // CHATBOT CASE
        try { clearInterval(handoverInterval); } catch (e) { }
        if (localStorage.getItem("mobileNumber")) {
            getConversationHistory(1, 10);
        } else {
            showInitialMessage()
        }
    }
    else if (run_app == true) { // LIVE-AGENT CASE
        console.log("first or refresh case for live agent ", conversationChats)
        await getConversationHistory(1, 10);
        handoverInterval = setInterval(() => {
            getConversationHistory(1, 2);
        }, 5000);
    }

    if (localStorage.getItem("mobileNumber")) {
        let msgEle = document.querySelector(".message-input");
        if (msgEle) msgEle.type = "text";
    }
});


// EVENT  LISTENERS
window.addEventListener('keydown', function (e) { // To process user input 
    if (e.which == 13) {
        insertMessage();
        e.preventDefault();
    }
})

setTimeout(() => {
    let ele = document.getElementById("mainDiv");
    if (!ele) return;
    ele.addEventListener("scroll", async (e) => {
        if (localStorage.getItem("currentService") == "live_agent") {
            if (
                e.target.scrollTop == 0 &&
                e.target.scrollHeight > e.target.clientHeight
            ) {
                pageNo++;
                let innerDiv = document.querySelector(".messages-content");
                let mainDivScroll = e.target.scrollTop;
                let innerDivScroll = innerDiv.offsetHeight;
                let afterInnerDivScroll = innerDiv.offsetHeight;
                let newHeight = mainDivScroll + afterInnerDivScroll - innerDivScroll;
                console.log("New height");
                console.log(newHeight);
                ele.scrollTop = newHeight + 350;
            } else {
                previousHeight = e.target.scrollTop;
            }
        }
    });
}, 20);


function pushHTML() {                          // it'll push initial html and css for chatbot
    // Create chat container
    var elemDiv = document.createElement('div');
    elemDiv.className = 'chat';
    elemDiv.id = 'chat-sec';
    document.querySelector('body').append(elemDiv);

    // Floating icon
    var elemDiv1 = document.createElement(`div`);
    elemDiv1.className = 'float-icon';
    elemDiv1.id = 'float-icon-chat';
    elemDiv1.innerHTML = `<img src=${botIcon} class="chat-icon-img"></i>`;
    // append float icon (no duplicate append of elemDiv)
    document.querySelector('body').append(elemDiv1);

    // inject styles and html structure
    document.head.insertAdjacentHTML("beforeend", `<style>
  @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@100;400;500;700&display=swap');
  @import url('https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css');

  #float-icon-chat,#float-icon-chat *, #chat-sec *, #chat-sec{box-sizing:border-box; word-break: break-word;font-family: "Roboto", sans-serif;}
  #chat-sec .fa, .far, .fas{font-family: "Font Awesome 5 Free" !important;}
  .mCSB_container{display: block;}
.mCSB_container::after{clear: both;display: block;content: '';}

/* bot avatar before pseudo */
.botMessage::before{ 
  content: "";
  background: url(${bot_icon_display_on_website}) center no-repeat;
  vertical-align: bottom;
  background-size: 25px;
  padding: -1px;
  display: inline-flex;
  margin-right: 5px;
  width: 28px;
  height: 28px;
  border-radius: 50%;
  border: 1px solid ${primaryColor};
  margin-bottom: 10px;
}
.chat {
  width: 400px;
  max-height: 0;
  z-index: 2;
  overflow: hidden;
  box-shadow: 0 5px 30px rgba(0, 0, 0, 0.2);
  background: #fff;
  border-radius: 20px;
  display: flex;
  justify-content: space-between;
  flex-direction: column;
  transition: 0.3s ease-in-out;
  z-index: 9999;
  position: fixed;
  height: 90%;
  right: 20px;
  bottom: 90px;
}
.chat.open {
  height: 90%;max-height: 600px;padding-bottom:60px;
}
.close-icon{
  position:absolute;right: 20px;top:50%;z-index: 1;transform: translateY(-50%);cursor: pointer;
}
#float-icon-chat {
  position: fixed;
  right: 15px;
  bottom: 15px;
  padding: 4px;
  border-radius: 50%;
  background: #fff;
  box-shadow: 0 0 15px #dadada;
  cursor: pointer;
  width: 55px;
  height: 55px;
  z-index: 100;
  border: 1px solid #333;justify-content:center;align-items:center;display:flex;
}
#float-icon-chat .fa-robot{color:#2f89cf;font-size:2rem;}
.float-icon img {
  max-width: 58px;
}
.chat-icon-img{
  width:100%;
  height:auto;
  border-radius:50%;
  margin: 0 auto;
}
.chat-title {
  flex: 0 1 45px;
  position: relative;
  z-index: 2;
  background: ${primaryColor};
  color: #fff;
  text-transform: uppercase;
  text-align: left;
  padding: 15px 10px 10px 11px;
  display: flex;
  align-items: center;box-shadow: 0 0 20px #ddd;position: relative;
}
.chat-title h1,
.chat-title h2 {
  font-weight: normal;
  font-size: 18px;
  line-height: 22px;
  margin: 0;
  padding: 0;
  font-weight: 700;
}
.chat-title h2 {
  color: rgba(255, 255, 255, 0.5);
  font-size: 8px;
  letter-spacing: 1px;
}
.chat-title .avatar {
  position: relative;
  z-index: 1;
  width: 55px;
  height: 20px;
  overflow: hidden;
  margin: 0 -15px 0 0;
  padding: 0;
}
.chat-title .avatar img {
  width: 45%;
  height: auto;
}

.min-icon{
  position:absolute;right: 60px;top:50%;z-index: 1;transform: translateY(-50%);cursor: pointer;
}
.messages {
  flex: 1 1 auto;
  color: rgba(255, 255, 255, 0.5);
  overflow-y: auto;
  position: relative;
  margin-bottom: 1px;
  padding: 15px 15px;
  background: ${botBackgroundColor};
}
.message {
  clear: both;
  padding: 6px 10px 7px;
  border-radius: 10px 10px 10px 0;
  background: ${bot_text_background};
  margin: 10px 0;
  font-size: 16px;
  line-height: 19px;
  position: relative;
  text-shadow: 0 1px 1px rgb(0 0 0 / 20%);
  color: ${bot_text_color};
  margin-bottom: 10px;
  display: inline-block;
  max-width: 75%;
  word-break: break-word;
}
.message a {
  color:blue;
}
.messages-content {
  height: 100%;
}
.selectedButton{
  color: white;
  padding: 10px;
  border-radius: 25px;
  margin: 2px;
  font-size: 15px;
  border: 1.5px solid ${primaryColor};
  cursor: pointer;
  background:${primaryColor};
}
.timestamp {
  position: absolute;
  bottom: -20px;left:0;
  font-size: 12px;
  color: #555;
min-width:35px;
}

.message-personal .timestamp{
  right:0
}
.avatar {
  z-index: 1;
  width: 30px;
  height: 30px;
  overflow: hidden;
  margin: 0;
  padding: 0;
}
.avatar img {
  width: 100%;
  height: auto;
}
.message-personal {
  float: right;
  color: ${mesage_personalColor};
  text-align: right;
  background:${mesage_personalBackground};
  border-radius: 10px 10px 0 10px;
  word-break: break-word;
  min-width: 35px
}
.uploaded-doc{
  float:right;
}
.uploaded-doc-section{
  height:150px
}
.message::before {
  left: auto;
  right: 0;
  border-right: none;
  border-left: 5px solid transparent;
  border-top: 4px solid #257287;
  bottom: -4px;
}
.loading::before {
  position: absolute;
  top: 50%;
  left: 50%;
  -webkit-transform: translate(-50%, -50%);
  transform: translate(-50%, -50%);
  content: "";
  display: block;
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background:#333;
  z-index: 2;
  margin-top: 4px;
  -webkit-animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  border: none;
  -webkit-animation-delay: 0.15s;
  animation-delay: 0.15s;
}
span {
  display: block;
  font-size: 0;
  width: 20px;
  height: 10px;
  position: relative;
}
.loading span::before {
  position: absolute;
  top: 50%;
  left: 50%;
  -webkit-transform: translate(-50%, -50%);
  transform: translate(-50%, -50%);
  content: "";
  display: block;
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: #333;
  z-index: 2;
  margin-top: 4px;
  -webkit-animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  margin-left: -7px;
}
.loading span::after {
  position: absolute;
  top: 50%;
  left: 50%;
  -webkit-transform: translate(-50%, -50%);
  transform: translate(-50%, -50%);
  content: "";
  display: block;
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: #333;
  z-index: 2;
  margin-top: 4px;
  -webkit-animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  animation: ball 0.45s cubic-bezier(0, 0, 0.15, 1) alternate infinite;
  margin-left: 7px;
  -webkit-animation-delay: 0.3s;
  animation-delay: 0.3s;
}
.message-box {
  flex: 0 1 40px;
  width: 100%;
  padding: 10px;
  position: relative;
  box-shadow: 0 0 19px #aaa;
}
.message-box .message-input {
  background: none;
  border: none;
  outline: none !important;
  resize: none;
  color: #000;
  font-size: 16px;
  height: 34px;
  line-height: 34px;
  margin: 0;
  padding-right: 20px;
  width: 80%;
}
.message-box textarea:focus:-webkit-placeholder {
  color: transparent;
}
.message-box .message-submit {
  position: absolute;
  z-index: 1;
  top: 10px;
  right: 10px;
  color: rgb(255, 255, 255);
  border: none;
  background: ${primaryColor};
  font-size: 10px;
  text-transform: uppercase;
  line-height: 1;
  padding: 10px;
  border-radius: 10px;
  transition: background 0.2s ease 0s;
  outline: none !important;
}

.message-box .message-upload {
  position: absolute;
  z-index: 1;
  top: 10px;
  right: 65px;
  color: rgb(255, 255, 255);
  border: none;
  background: ${primaryColor};
  font-size: 10px;
  text-transform: uppercase;
  line-height: 1;
  padding: 10px;
  border-radius: 10px;
  transition: background 0.2s ease 0s;
  outline: none !important;
}

.fa-paper-plane {
  font-size: 20px;
}

.fa-file {
  font-size: 20px;
}
.message-box .message-submit:hover {
  background: ${primaryColor};
}
.mCSB_scrollTools {
  margin: 1px -3px 1px 0;
  opacity: 0;
}
.mCSB_inside > .mCSB_container {
  margin-right: 0px;
  padding: 0 10px;
}
.mCSB_scrollTools .mCSB_dragger .mCSB_dragger_bar {
  background-color: rgba(0, 0, 0, 0.5) !important;
}
.options {
  text-decoration: underline;
  color: #2d91c4;
  cursor: pointer;
  display: inline;
}
.login_div .content {
  position: relative !important;
  background-color: #f6fcfa;
}
.btn-section{
  padding: 3px 0px;
}
.img-caption{
  padding: 6px 10px 7px;
}
.btn-style{
  padding: 10px;
  border-radius: 25px;
  background: white;
  margin: 2px;
  font-size: 15px;
  border: 1.5px solid ${primaryColor};
  color: ${primaryColor};cursor: pointer;
}
.img-section {
  max-width: 75%;
  display: inline-block;
  padding: 5px;
  border-radius: 7px;
  background-color: #e3e4e5;
  margin-top: 20px;
  color: #333;
}
.actual-image{
  min-width: 200px;
  max-width: 100%;width: auto;display: inline-block;
}
.btn-disable{
  opacity:0.5;
  pointer-events:none;
}
.input-action{
  pointer-events: none;
    opacity: 0.5;
}
.chat #inputSection{
  position:absolute;width:100%;bottom:0;left:0;z-index:1;background:#fff;
}
.chat-confimration-wrap{display:none;position:absolute;width:100%;height:100%;background:rgba(255,255,255,0.8);z-index: 3;}
.chat-close-confirm .chat-confimration-wrap{display:block}
.chat-confirmation{position: absolute;width: 80%;min-height: 30%;z-index: 11;background-color: #fff;top: 50%;left: 50%;
  top: 50%;transform: translate(-50%,-50%);border-radius: 15px;box-shadow: 0 0 20px #bababa;text-align: center;display: none;flex-direction: column;
  justify-content: center;align-items: center;}
  .chat-confirmation h2{color: ${chat_confirmatioButtonBackground_color};font-size: 20px;text-align: center;margin: 10px auto;position: relative;width: 100%;}
  .chat-confirmation p{text-align: center;margin: 5px auto;}
  .chat-confirmation button{background-color: ${chat_confirmatioButtonBackground_color};color: #fff;outline: none;border: none;padding: 10px 20px;margin-top: 20px;margin-bottom: 20px;text-align: center;
  width: 150px;cursor:pointer;}
  .chat-close-confirm .chat-confirmation{display:flex}
@media only screen and (max-width:991px) {
  .chat.open{max-height: 100%;height: 100%;width: 100%;max-width:100%;border-radius:0;margin: 0;left:0;right:0;top:0;}
  #float-icon-chat.show-float-chat-icon{display:none !important;}
}
@media only screen and (max-height:600px) {
  .chat.open {
    height: 90%;
    max-height: 400px;
    padding-bottom: 60px;
}
}
@keyframes ball {
  from {
    -webkit-transform: translateY(0) scaleY(0.8);
            transform: translateY(0) scaleY(0.8);
  }
  to {
    -webkit-transform: translateY(-10px);
            transform: translateY(-10px);
  }
}
  </style>`)

    document.querySelector('.chat').innerHTML = `
  <div class="chat-confimration-wrap"></div>
  <div class="chat-confirmation">
    <h2>Confirm Exit? <div onclick="ClearChatConfirm()" class="close-icon"><i class="far fa-times-circle fa-lg closeIcon"></i></div></h2>
    <p>${confirm_exit_body_message}</p>
    <button class="chat-close-btn" onclick="ClearChat()">Confirm</button>
  </div>
  <div class="chat-title">
  <figure class="avatar">
      <img src="${bot_icon_display_on_website}" />
  </figure>
  <div>
      <h1 class="text-light">${botTitle}</h1>
  </div>

  <div onclick="toggleChat()" class="min-icon"><i class="fa fa-minus fa-lg closeIcon"></i></div>
  <div onclick="ClearChatConfirm()" class="close-icon"><i class="far fa-times-circle fa-lg closeIcon"></i></div>
</div>
<div class="messages" id="mainDiv">
  <div class="messages-content"></div>
</div>
<div id="inputSection" class="message-box">
  
  <input type="text" class="message-input" placeholder="Type message..."></input>

  <button class="message-upload" onclick="callFileUpload()" ><i class="fas fa-file"></i></button>
  <input  type="file" style="display:none" id="fileUpload" onchange="fileUpload()"> </input>

  <button type="submit" class="message-submit" onclick="insertMessage()"> <i class="fas fa-paper-plane"></i></button>
</div>`;

    elemDiv1.addEventListener("click", function () {
        toggleChat();
    });
}

// return event.keyCode === 8 || event.charCode >= 48 && event.charCode <= 57

function numCheck(event) {
    let ele = document.querySelector('.message-input');
    if (ele && ele.type != "text") {
        if (event.keyCode == 69 || event.keyCode == 189) {
            ele.value = phoneValue.substring(0, phoneValue.length);
        } else {
            phoneValue = ele.value;
        }
        if (phoneValue >= 10) {
            ele.value = ele.value.substring(0, 10)
        }
    }
}


// === API Caller (renamed to avoid conflicts) ===
async function chatApiCaller(body, url, typeOfMsg) {
    try {
        let options = {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(body || {})
        };
        console.log("chatApiCaller -> ", url ? url : apiUrl, options);
        let response = await fetch(url ? url : apiUrl, options);
        const data = await response.json();
        return data;
    } catch (err) {
        console.error("chatApiCaller error:", err);
        return null;
    }
}

function startStory(keyword) {
    setTimeout(() => {
        let msgContent = document.querySelector('.messages-content');
        enableInputArea();
        fetchChat(keyword);
    }, 250);

    setTimeout(() => {
        getConversationHistory(1, 10);
    }, 1000);
    if (toggleCount == 0) {
        handoverInterval = setInterval(() => {
            getConversationHistory(1, 40);
        }, 3000);

    }
}

toggleCount = 0;

function setWithExpiry(key, value, ttl) {
    const now = new Date()
    const item = {
        value: value,
        expiry: now.getTime() + ttl // Expiry time in milliseconds
    }
    localStorage.setItem(key, JSON.stringify(item))
}

function getWithExpiry(key) {
    const itemStr = localStorage.getItem(key)
    if (!itemStr) {
        return null
    }
    const item = JSON.parse(itemStr)
    const now = new Date()
    if (now.getTime() > item.expiry) {
        localStorage.clear()
        return null
    }
    return item.value
}

// Example usage:
// Set data to expire after 1 hour (3600000 milliseconds)

// Retrieve data, will return null if expired or not found
const myValue = getWithExpiry('myKey')
console.log(myValue)

function toggleChat() {
    isChatOpen ? isChatOpen = false : isChatOpen = true
    if (this.isChatOpen) {
        sessionCheck = getWithExpiry('sessionTime')
        if (sessionCheck == null) {
            localStorage.removeItem("toggleCount");
            conversationChats = [];
        }

        if (startInput == 'no_startInput') {
            if (localStorage.getItem('toggleCount') == null) {
                let msgContent = document.querySelector('.messages-content');
                msgContent.innerHTML = '';
                console.log("chatclear");
                handoverInterval = false;
                run_app = false;
                localStorage.setItem("mobileNumber", getUUID());

                localStorage.setItem("currentService", "live_agent");

                console.log(localStorage);
                showInitialMessage();
            }
            else {
                console.log("else")
                toggleCount = localStorage.getItem('toggleCount');
                getConversationHistory(1, 40);
                if (toggleCount != 0) {
                    handoverInterval = setInterval(() => {
                        getConversationHistory(1, 40);
                    }, 3000);
                }
            }
        }
        else {
            run_app = true;
            startStory(startInput);
        }

        document.getElementById('chat-sec')?.classList.add('open');
        document.getElementById('float-icon-chat').classList.add('show-float-chat-icon');
    } else {
        document.getElementById('chat-sec')?.classList.remove('open');
        document.getElementById('float-icon-chat').classList.remove('show-float-chat-icon');
        if (handoverInterval) {
            clearInterval(handoverInterval);
            toggleCount = localStorage.getItem('toggleCount');
            console.log("handoverInterval:", handoverInterval, toggleCount)
        }
        else {
            let msgContent = document.querySelector('.messages-content');
            if (msgContent) msgContent.innerHTML = '';
            console.log("chatclear");
        }
    }
}

//Function which will take data from user (button selection or input) and fetch data from API caller to update chat area , loading animation show and hide activity
async function fetchChat(msgData, typeOfMsg) {
    console.log(msgData)
    let msgContent = document.querySelector('.messages-content');
    let child = document.createElement("div");
    child.classList.add("mCSB_container")
    child.innerHTML = '<div class="message loading "><span></span></div>';
    msgContent.append(child);
    var currentTime = new Date();

    // Build formatted time (YYYY-MM-DD hh:mm:ss)
    var currentDate = new Date();
    var year = currentDate.getFullYear();
    var month = String(currentDate.getMonth() + 1).padStart(2, '0');
    var day = String(currentDate.getDate()).padStart(2, '0');
    var hours = String(currentDate.getHours()).padStart(2, '0');
    var minutes = String(currentDate.getMinutes()).padStart(2, '0');
    var seconds = String(currentDate.getSeconds()).padStart(2, '0');
    var formattedTime = year + '-' + month + '-' + day + ' ' + hours + ':' + minutes + ':' + seconds;
    console.log("Current Time: " + formattedTime);

    let data = await chatApiCaller({
        sender: localStorage.getItem("mobileNumber"),
        vendor_name: vendor_id,
        service_type: "web",
        message: [
            {
                type: "text",
                data: msgData,
                date: formattedTime
            }]
    }, "", typeOfMsg)

    if (data) {
        try { document.querySelector('.loading').remove(); } catch (e) { }
    }
}

//function which will show chats depending on its type
function showMessages(data) {
    console.log(data)
    data.forEach((element) => {
        let final = JSON.parse(element.text);
        final.forEach((innerEle) => {
            if (innerEle.type == "text") {
                enableInputArea();
                showTextMessage(innerEle);
            } else if (innerEle.type == "button") {
                disableInputArea();
                showBTN(innerEle)
            } else if (innerEle.type == "image") {
                disableInputArea();
                showImage(innerEle);
            } else if (innerEle.type == "input") {
                enableInputArea(innerEle);
                showTextMessage(innerEle);
            } else if (innerEle.type == "input_button") {
                enableInputArea();
                showBTN(innerEle)
            } else if (innerEle.type == "upload") {
                enableInputArea();
                showTextMessage(innerEle);
            }
        })
    });
}


function enableInputArea(input) {
    if (input?.phone) phoneInput = false;
    else phoneInput = false
    let inputSection = document.querySelector('.message-box');
    inputSection.className = inputSection.className.split(" ")[0];
}
function disableInputArea() {
    let inputSection = document.querySelector('.message-box');
    inputSection.className = inputSection.classList[0] + " input-action";
    let msgBox = document.querySelector('.message-input');
    if (msgBox) msgBox.blur();
}

firstMessageTime = "";
const new_datetime = new Date();
console.log(new_datetime);

function showTextMessage(data) {
    let cls = (data.from == "user") ? "message-personal" : "";
    let botMessageCls = (data.from == "user") ? "notBotMessage" : "botMessage";

    let time =
        data.type === "input_button"
            ? ""
            : data.conversation_time
                ? new Date(data.conversation_time + "Z").toLocaleTimeString(undefined, { timeZone: Intl.DateTimeFormat().resolvedOptions().timeZone, hour12: false }).split(':').slice(0, 2).join(':')
                : new_datetime.getHours() + ":" + new_datetime.getMinutes();

    let formattedDate = new_datetime.toISOString();
    formattedDate = formattedDate.slice(0, -1);
    firstMessageTime = formattedDate;

    let msgContent = document.querySelector('.messages-content');
    let child = document.createElement("div");
    child.classList.add("mCSB_container", botMessageCls)

    child.innerHTML = `<div class="message ${cls} ">  ${data.data ? data.data : data.text ? data.text : data.message.data}  <div class="timestamp">  ${time}  </div></div>`;
    msgContent.append(child);

    scrollToTop();
}

function insertMessage() {
    let msg = document.querySelector('.message-input');
    if (!msg) return;
    if (msg.value.trim() == '') {
        return false;
    }

    if (phoneInput) {

        if (msg.value.trim().length != 10) return;
        let msgContent = document.querySelector('.messages-content');
        let child = document.createElement("div");
        child.classList.add("mCSB_container");
        child.innerHTML = `${'<div class="message message-personal">' + msg.value + '<div class="timestamp">' + new Date().getHours() + ":" + new Date().getMinutes() + '</div></div>'}`;
        msgContent.append(child);
        localStorage.setItem("currentService", "chatbot")
        localStorage.setItem("mobileNumber", msg.value);
        fetchChat(msg.value);

        // LIVE AGENT HANDOVER

        handoverInterval = setInterval(() => {
            getConversationHistory(1, 2);
        }, 5000);


        phoneValue = ""
        msg.type = "text";
        msg.value = "";
        msg.placeholder = "Type message...";
        scrollToTop();
        return;
    } else {
        let msgContent = document.querySelector('.messages-content');
        let child = document.createElement("div");
        child.classList.add("mCSB_container");
        child.innerHTML = `${'<div class="message message-personal">' + msg.value + '<div class="timestamp">' + new Date().getHours() + ":" + new Date().getMinutes() + '</div></div>'}`;
        msgContent.append(child);
    }
    if (run_app) {
        fetchChat(msg.value.trim());

    }
    else {
        if (localStorage.getItem("toggleCount") == null) {
            localStorage.setItem("toggleCount", 1);
            toggleCount = 0;
        }
        startStory(msg.value.trim());
        run_app = true;
    }
    // setting the sessionTime at every message so it will be set on last message
    setWithExpiry('sessionTime', 'active', sessionTime);
    msg.value = "";
    msg.placeholder = "Type message...";
    scrollToTop();
}



function showImage(data) {
    let cls = (data.from == "user") ? "uploaded-doc" : "";
    let msgContent = document.querySelector('.messages-content');
    let child = document.createElement("div");
    if (cls) {
        child.classList.add("mCSB_container", "img-section", "uploaded-doc");
    } else {
        child.classList.add("mCSB_container", "img-section");
    }
    child.innerHTML = `<img src='${data.data}' class="actual-image ${data.type == "image-doc" ? "uploaded-doc-section" : ''}"/><div class="img-caption">${data?.caption ? data?.caption : ""}</div>`
    msgContent.append(child)
    setTimeout(() => {
        scrollToTop();
    }, 250)
}


function btnActionShow(text) {
    let msg = document.querySelector('.message-input');
    let msgContent = document.querySelector('.messages-content');
    let child = document.createElement("div");
    child.classList.add("mCSB_container");
    child.innerHTML = `${'<div class="message message-personal">' + text + '<div class="timestamp">' + new Date().getHours() + ":" + new Date().getMinutes() + '</div></div>'}`;
    msgContent.append(child);
}


function showBTN(data) {
    data.title = data.description;
    if (data.title) {
        let msgContentTitle = document.querySelector('.messages-content');
        let childTitle = document.createElement("div");
        childTitle.classList.add("mCSB_container", "botMessage");
        childTitle.innerHTML = `${'<div class="message ">' + data.title + '</div>'}`;
        msgContentTitle.append(childTitle)
    }

    if (data.live_agent) liveAgentHandOverButtonValue = data.live_agent;

    // for button option
    let listBrand = data.section[0].buttons;
    let msgContent = document.querySelector('.messages-content');
    let child = document.createElement("div");
    child.classList.add("mCSB_container", "btn-section")
    for (let i = 0; i < listBrand.length; i++) {
        let btn = document.createElement("button");
        btn.classList.add("btn-style")
        btn.onclick = function () {
            scrollToTop();
            btn.classList.add("selectedButton");
            btnActionShow(listBrand[i].title)
            buttonAction(listBrand[i].reply);
        };
        btn.innerHTML = listBrand[i].title;
        child.appendChild(btn);
    }

    // disable buttons if from bot (for fetched history)
    setTimeout(() => {
        if (data.from == "bot") {
            document.querySelectorAll('.btn-style').forEach(elem => {
                elem.classList.add('btn-disable')
                elem.disabled = true;
            });
        }
    }, 100)

    msgContent.append(child);
    scrollToTop();
}

function buttonAction(val) {
    if (val == liveAgentHandOverButtonValue) { //Live agent handover activities
        fetchChat(val);
        localStorage.setItem("currentService", "live_agent")
        setTimeout(() => {
            getConversationHistory(1, 10);
        }, 3000);
        handoverInterval = setInterval(() => {
            getConversationHistory(1, 2);
        }, 5000);
    } else {  // normal button selection response
        fetchChat(val);
    }
    scrollToTop();
}


//helper fucntions 
function scrollToTop() {
    let messageArea = document.querySelector('.messages');
    if (messageArea) messageArea.scrollTop = messageArea.scrollHeight;
}


function ClearChat() {  // clean up activities ( local storage , chat array , conversation interval ,pagination variables , chat area )
    run_app = false;
    conversationChats = [];
    try { clearInterval(handoverInterval); } catch (e) { }
    handoverInterval = false;
    pageNo = 0;

    localStorage.clear();
    toggleCount = 0;

    isChatOpen ? isChatOpen = false : isChatOpen = true
    isChatConfirmOpen ? isChatConfirmOpen = false : isChatConfirmOpen = true;
    document.getElementById('chat-sec')?.classList.remove('chat-close-confirm');
    document.getElementById('float-icon-chat').classList.remove('show-float-chat-icon');
    document.getElementById('chat-sec')?.classList.remove('open');
    let msgContent = document.querySelector('.messages-content');
    if (msgContent) msgContent.innerHTML = '';
    showInitialMessage();

}


function ClearChatConfirm() {
    isChatConfirmOpen ? isChatConfirmOpen = false : isChatConfirmOpen = true;
    if (this.isChatConfirmOpen) {
        document.getElementById('chat-sec')?.classList.add('chat-close-confirm');
        document.getElementById('float-icon-chat').classList.add('show-float-chat-icon');
    } else {
        document.getElementById('chat-sec')?.classList.remove('chat-close-confirm');
        document.getElementById('float-icon-chat').classList.remove('show-float-chat-icon');
    }
}

function showInitialMessage() {   // to show initial message 
    showMessages(initialMesssage);
    let mi = document.querySelector(".message-input");
    if (mi) mi.type = "text";
}

async function getConversationHistory(pageNo, pageSize) {   // It'll get conversations frim api by passing required payload and show chats 
    enableInputArea();
    var currentDate = new Date();
    console.log(currentDate.getSeconds());

    let firstMessage = {
        "action-type": "text-reply",
        text: welcomeMessage,
        delay: 0,
        enable_acculync: null,
        alias: "",
        vendor_name: "RMLwhatsappbot",
        sender_id: "F38907AB-F4B5-DAD2-2BD7-7131970CBFAA",
    };
    let welcomeMessage_dict = {
        "conversation_id": "fcaef246-d7bc-11ee-9af0-0242ac130005",
        "enduser_message": "",
        "agent_message": JSON.stringify(firstMessage),
        "date_created": firstMessageTime,
        "message_type": "text",
        "conversation_time": firstMessageTime,
        "service_type": "web",
        "encrypted": false,
        "enduser_id": " ",
        "agent_id": null,
        "vendor_id": vendor_id
    };

    if (conversationChats.length == 0) {
        conversationChats.push(welcomeMessage_dict);
    }

    let payload = {
        "vendor_name": vendor_id,
        "customer_identifier": localStorage.getItem("mobileNumber"),
        "service_type": "web"
    };

    let endUserDetails = await chatApiCaller(payload, FETCH_ENDUSER_DETAIILS_API_LINKS)

    let enduser_id = endUserDetails ? endUserDetails.enduser_id : null;
    console.log("enduser_id:", enduser_id);

    convo_payload = {
        "enduser_id": enduser_id,
        "data_page_limit": 40
    }

    let data = await chatApiCaller(convo_payload, convo_url);

    if (!data || !data.results) {
        // nothing to show or error from backend
        return;
    }

    convo_length = conversationChats.length;
    if (conversationChats.length >= 0 && conversationChats.length <= data.results.length && data.page_number == 1) {
        let indexNo;
        if (convo_length == 1) {
            data.results.forEach((innerEle1) => {
                conversationChats.push(innerEle1);
            });
            show();
            scrollToTop();
            console.log("convo_length = 1", conversationChats);
            console.log(data.results);
        }
        else {
            for (n = data.results.length; n > 0; n--) {
                if (conversationChats[convo_length - 1].conversation_id == data.results[n - 1].conversation_id) {
                    indexNo = n;
                    count = 0;
                    while (indexNo < data.results.length) {
                        conversationChats.push(data.results[indexNo]);
                        indexNo++;
                        count++;
                    }
                    if (count > 0) {
                        show();
                        scrollToTop();
                        console.log("for loop", conversationChats);
                        console.log(data.results);
                    }
                    break;
                }
            }
        }
    }
    else if (data.results.length == 40 && convo_length >= 41) {
        let indexNo;
        for (n = 40; n > 0; n--) {
            if (conversationChats[convo_length - 1].conversation_id == data.results[n - 1].conversation_id) {
                indexNo = n;
                count = 0;
                while (indexNo < 40) {
                    conversationChats.push(data.results[indexNo]);
                    conversationChats.shift();
                    indexNo++;
                    count++;
                }
                if (count > 0) {
                    show();
                    scrollToTop();
                    console.log("else if", conversationChats);
                    console.log(data.results);
                }
                break;
            }
        }
    }

}


function show() {   // It'll show the chats depending on message type by itearting conversations chat array 
    let ele = document.querySelector('.messages-content');
    if (!ele) return;
    ele.innerHTML = '';
    let mainDivEle = document.getElementById("mainDiv");

    conversationChats.forEach((innerEle) => {
        if (innerEle.enduser_message) {
            let data = JSON.parse(innerEle.enduser_message).message[0];
            data.from = "user";
            data.conversation_time = innerEle.conversation_time
            if (data.type == "text") {
                enableInputArea();
                showTextMessage(data);
            } else if (data.type == "button") {
                enableInputArea();
                showBTN(data)
            } else if (data.type == "image") {
                enableInputArea();
                showImage(data);
            } else if (data.type == "input") {
                enableInputArea();
                showTextMessage(data);
            } else if (data.type == "input_button") {
                enableInputArea();
                showBTN(data)
            } else if (data.type == "document") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"user\"}`;
                showImage(JSON.parse(format));
            } else if (data.type == "audio") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"user\"}`;
                showImage(JSON.parse(format));
            } else if (data.type == "video") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"user\"}`;
                showImage(JSON.parse(format));
            }
        } else {
            let data;
            data = JSON.parse(innerEle.agent_message).message ? JSON.parse(innerEle.agent_message).message : JSON.parse(innerEle.agent_message);
            data.type = data["action-type"];
            if (!data.type) {
                data = JSON.parse(innerEle.agent_message);
                data.conversation_time = innerEle.conversation_time;
                showTextMessage(data);
                return;
            }
            data.from = "bot";
            data.conversation_time = innerEle.conversation_time;
            if (data.type == "text-reply") {
                enableInputArea();
                showTextMessage(data);
            } else if (data.type == "interactive-list") {
                enableInputArea();
                showBTN(data)
            } else if (data.type == "image") {
                enableInputArea();
                showImage(data);
            } else if (data.type == "input") {
                enableInputArea();
                showTextMessage(data);
            } else if (data.type == "input_button") {
                enableInputArea();
                showBTN(data)
            } else if (data.type == "document") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"agent\"}`;
                showImage(JSON.parse(format));
            } else if (data.type == "audio") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"agent\"}`;
                showImage(JSON.parse(format));
            } else if (data.type == "video") {
                let format = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br><a href='${data.data}'>${data.data}</a>\",\"date\": \"${data.conversation_time}\",\"from\":\"agent\"}`;
                showImage(JSON.parse(format));
            }
        }
    })

    mainDivEle.scrollTop = (previousHeight || 0) + 100;  // To set scroll bar position once new message added in conversation

}

//FILE UPLOAD SECTION
function callFileUpload() {
    document.getElementById("fileUpload").click();
}

async function fileUpload() {
    let file = document.getElementById("fileUpload").files[0];
    console.log(file)
    if (file) {
        const data = new FormData();
        data.set('file', file);
        let res = await uploader(data);
        let imageFormat = `{\"type\": \"image-doc\",\"data\": \"${fileImage}\",\"caption\":\"<br>${res.data.fname}\",\"date\": \"\",\"from\":\"user\"}`;
        showImage(JSON.parse(imageFormat));
        //
        let requestMsg = ''
        let type = "";
        if (file.type.includes("image")) type = "image";
        else if (file.type.includes("audio")) type = "audio";
        else if (file.type.includes("video")) type = "video";
        else type = "document";

        if (res.data && res.data.success) {
            requestMsg = [{ type, data: res.data.Location }]
        } else {
            requestMsg = [{ type: "text", data: 'Upload Failed' }]
        }

        fetchChat(requestMsg, type);
    }
}

async function uploader(formData) {
    let options = {
        method: "POST",
        body: formData
    }
    let response = await fetch(fileUploadUrl, options);
    let finalResponse = await response.json();
    return finalResponse;
}
