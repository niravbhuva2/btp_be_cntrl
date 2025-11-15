const cds = require("@sap/cds");
const { SELECT, INSERT, UPDATE, DELETE } = cds.ql;
const lo_actionHandler = require("./ActionHandler");
module.exports = cds.service.impl((srv) => {
  srv.on("MarkAsobsolete", lo_actionHandler.MarkAsobsolete);
  srv.on("READ", "OutputData", async (req) => {
    //connect to DB Table
    const { Assesments } = cds.entities("btp.c");

    //initlize the transaction
    const tx = cds.tx(req);

    SELECT;
    const aAssesments = await tx.run(SELECT.from(Assesments));

    var aJsonOutput = [];
    aAssesments.forEach((item) => {
      aJsonOutput.push({
        ID: "c53dd30b-4cd3-41ed-ad1b-2c6a6238020c",
        COLUMN1: item.AgendaId,
        COLUMN2: item.DueDate,
        COLUMN3: item.StartDate,
      });
    });

    console.log(aAssesments, "ass");
    //select the data
    return aJsonOutput;
  });

  srv.before("CREATE", "Assesments", (req) => {
    if (req.data.StartDate > req.data.EndDate) {
      req.error({
        code: 501,
        message: "End date can not be earlier then start date",
        target: "in/EndDate",
      });
    }

    if (req.data.DueDate < req.data.StartDate) {
      req.error({
        code: 501,
        message: "Due date can not be earlier then start date",
        target: "in/DueDate",
      });
    }

    req.data.AgendaId = " Agenda-01";
  });

  srv.after("READ", "Assesments", (data, req) => {
    console.log(data, "data");
    data.forEach((item) => {
      //write some logic to calculate status for this item
      let ls_status_info = _CalculatedStatus(item);
      item.OverallStatus = ls_status_info.OverallStatus;
      item.OverallStatusCriticality = ls_status_info.OverallStatusCriticality;
    });
    console.log(data, "data");
  });
});

const _CalculatedStatus = (data) => {
  if (!data.StartDate || !data.EndDate || !data.DueDate) {
    return {
      OverallStatus: "In Preparation",
      OverallStatusCriticality: 0,
    };
  } else {
    let iv_today = new Date();
    iv_today.setHours(0, 0, 0, 0);
    let iv_duedate = new Date(data.DueDate);
    iv_duedate.setHours(0, 0, 0, 0);

    return iv_duedate < iv_today
      ? {
          OverallStatus: "OverDue",
          OverallStatusCriticality: 1,
        }
      : {
          OverallStatus: "On Track",
          OverallStatusCriticality: 3,
        };
  }
};
