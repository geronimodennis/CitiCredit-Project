using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BLL.entity
{
    public class PropertyQuestion 
    {
        private String _QuestionText;
        private String _SelectAnswer;

        private IList<PropertyQuestionAnswerOption> _AnswerOptions = new List<PropertyQuestionAnswerOption>();
        public string QuestionText{
            get
            {
                return _QuestionText;
            }
            set
            {
                _QuestionText = value;
            }
        }
        public string SelectAnswer{
            get
            {
                return _SelectAnswer;
            }
            set
            {
                _SelectAnswer = value;
            }
        }
        public IList<PropertyQuestionAnswerOption> AnswerOptions 
        {
            get
            {
                return _AnswerOptions;
            }
            set
            {
                _AnswerOptions =  value;
            }
        }
    }
        [Serializable]
        public class PropertyQuestionAnswerOption
        {
            private string _AnswerDescription;
            private string _AnswerText;
            public string AnswerDescription
            {
                get
                {
                    return _AnswerDescription;
                }
                set
                {
                    _AnswerDescription = value;
                }
            }
            public string AnswerText
            {
                get
                {
                    return _AnswerText;
                }
                set
                {
                    _AnswerText = value;
                }
            }
        }
}

